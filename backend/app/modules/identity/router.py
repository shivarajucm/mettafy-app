"""/auth and /me: registration, sign-in (with two-step code for
professionals and admins), token refresh, profile and onboarding."""

import jwt
import pyotp
from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.db import get_db
from app.core.deps import current_user
from app.core.security import (
    access_token,
    decode,
    hash_password,
    mfa_ticket,
    new_totp_secret,
    refresh_token,
    restore_ticket,
    verify_password,
    verify_totp,
)

from app.modules.archive import service as archive
from app.modules.archive.models import ColdArchive

from .models import AccountStatus, Role, User
from .schemas import (
    AuthOut,
    DeleteAccountIn,
    LoginIn,
    MfaIn,
    MfaSetupOut,
    OnboardingIn,
    PasswordChangeIn,
    ProfilePatch,
    RefreshIn,
    RegisterIn,
    RestoreIn,
    UserOut,
)

router = APIRouter(tags=["identity"])


def _tokens(u: User) -> AuthOut:
    return AuthOut(
        access_token=access_token(u.id, u.role.value),
        refresh_token=refresh_token(u.id),
        user=UserOut.of(u),
    )


@router.post("/auth/register", response_model=AuthOut, status_code=201)
async def register(body: RegisterIn, db: AsyncSession = Depends(get_db)):
    if not body.confirm_adult:
        raise HTTPException(422, "Mettafy is for adults aged 18 and over")
    email = body.email.lower()
    exists = await db.scalar(select(func.count()).select_from(User).where(User.email == email))
    # An account in cold storage keeps its email: signing in offers the restore.
    if exists or await archive.find(db, email):
        raise HTTPException(409, "An account with this email already exists")
    u = User(
        email=email,
        password_hash=hash_password(body.password),
        role=Role.consumer,
        first_name=body.first_name.strip(),
        full_name=body.first_name.strip(),
    )
    db.add(u)
    await db.flush()
    await audit(db, "account.created", actor_id=u.id, actor_role="consumer", target_type="user", target_id=u.id)
    await db.commit()
    return _tokens(u)


@router.post("/auth/login", response_model=AuthOut)
async def login(body: LoginIn, db: AsyncSession = Depends(get_db)):
    u = await db.scalar(select(User).where(User.email == body.email.lower()))
    if u is None:
        arc = await archive.find(db, body.email, body.role.value)
        if arc is not None and verify_password(arc.password_hash, body.password):
            return AuthOut(restore_available=True, restore_ticket=restore_ticket(arc.id),
                           archived_at=arc.archived_at)
    # Same message for every failure: don't reveal which emails exist.
    if u is None or not verify_password(u.password_hash, body.password) or u.role != body.role:
        raise HTTPException(status.HTTP_401_UNAUTHORIZED, "Email or password is not right")
    if u.status in (AccountStatus.locked, AccountStatus.suspended):
        raise HTTPException(status.HTTP_403_FORBIDDEN, "This account is not available. Contact support.")
    if u.role in (Role.professional, Role.admin) or u.mfa_enabled:
        return AuthOut(mfa_required=True, mfa_ticket=mfa_ticket(u.id))
    await audit(db, "auth.signed_in", actor_id=u.id, actor_role=u.role.value)
    await db.commit()
    return _tokens(u)


@router.post("/auth/restore", response_model=AuthOut)
async def restore(body: RestoreIn, db: AsyncSession = Depends(get_db)):
    """Brings a deleted account back from cold storage, after /auth/login
    confirmed the password."""
    try:
        arc_id = decode(body.ticket, "restore")
    except jwt.InvalidTokenError:
        raise HTTPException(401, "That step timed out. Sign in again.") from None
    arc = await db.get(ColdArchive, arc_id)
    if arc is None:
        raise HTTPException(404, "This account can't be restored. Contact support.")
    try:
        u, _ = await archive.restore(db, arc, actor_id=arc.user_id, actor_role=arc.role)
    except ValueError:
        raise HTTPException(409, "Another account uses this email now. Contact support.") from None
    await db.commit()
    if u.role in (Role.professional, Role.admin) or u.mfa_enabled:
        return AuthOut(mfa_required=True, mfa_ticket=mfa_ticket(u.id))
    return _tokens(u)


@router.post("/auth/mfa", response_model=AuthOut)
async def mfa(body: MfaIn, db: AsyncSession = Depends(get_db)):
    try:
        uid = decode(body.ticket, "mfa")
    except jwt.InvalidTokenError:
        raise HTTPException(401, "That step timed out. Sign in again.") from None
    u = await db.get(User, uid)
    if u is None or not u.totp_secret or not verify_totp(u.totp_secret, body.code):
        raise HTTPException(401, "That code didn't work. Check the time on your phone and try again.")
    await audit(db, "auth.signed_in", actor_id=u.id, actor_role=u.role.value, meta={"mfa": True})
    await db.commit()
    return _tokens(u)


@router.post("/auth/refresh", response_model=AuthOut)
async def refresh(body: RefreshIn, db: AsyncSession = Depends(get_db)):
    try:
        uid = decode(body.refresh_token, "refresh")
    except jwt.InvalidTokenError:
        raise HTTPException(401, "Session expired") from None
    u = await db.get(User, uid)
    # A person with a pending deletion keeps their session so they can cancel it.
    if u is None or u.status not in (AccountStatus.active, AccountStatus.pending_deletion):
        raise HTTPException(401, "Session expired")
    return _tokens(u)


@router.get("/me", response_model=UserOut)
async def me(user: User = Depends(current_user)):
    return UserOut.of(user)


@router.patch("/me", response_model=UserOut)
async def update_me(body: ProfilePatch, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    if body.first_name is not None:
        user.first_name = body.first_name.strip()
    if body.full_name is not None:
        user.full_name = body.full_name.strip()
    if body.profile is not None:
        user.profile = {**(user.profile or {}), **body.profile}
    await db.commit()
    return UserOut.of(user)


@router.post("/me/onboarding", response_model=UserOut)
async def complete_onboarding(
    body: OnboardingIn, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)
):
    if body.first_name:
        user.first_name = body.first_name.strip()
        if not user.full_name or user.full_name == user.email:
            user.full_name = user.first_name
    user.profile = {**(user.profile or {}), **body.profile}
    user.onboarded = True
    await audit(db, "onboarding.completed", actor_id=user.id, actor_role=user.role.value)
    await db.commit()
    return UserOut.of(user)


@router.post("/me/password", status_code=204)
async def change_password(
    body: PasswordChangeIn, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)
):
    if not verify_password(user.password_hash, body.current):
        raise HTTPException(400, "Your current password is not right")
    user.password_hash = hash_password(body.new)
    await audit(db, "auth.password_changed", actor_id=user.id, actor_role=user.role.value)
    await db.commit()


@router.post("/me/mfa/setup", response_model=MfaSetupOut)
async def mfa_setup(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Starts authenticator-app setup. Confirm with /me/mfa/confirm."""
    if user.mfa_enabled:
        raise HTTPException(409, "Two-step sign-in is already on. Turn it off first to set up a new app.")
    user.totp_secret = new_totp_secret()
    await db.commit()
    uri = pyotp.TOTP(user.totp_secret).provisioning_uri(name=user.email, issuer_name="Mettafy")
    return MfaSetupOut(secret=user.totp_secret, otpauth_uri=uri)


@router.post("/me/mfa/confirm", response_model=UserOut)
async def mfa_confirm(body: dict, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    code = str(body.get("code", ""))
    if not user.totp_secret or not verify_totp(user.totp_secret, code):
        raise HTTPException(400, "That code didn't work")
    user.mfa_enabled = True
    await audit(db, "auth.mfa_enabled", actor_id=user.id, actor_role=user.role.value)
    await db.commit()
    return UserOut.of(user)


@router.post("/me/mfa/disable", response_model=UserOut)
async def mfa_disable(body: dict, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Members may turn two-step off with a current code. Professionals and
    administrators must keep it."""
    if user.role != Role.consumer:
        raise HTTPException(403, "Two-step sign-in is required for this account.")
    if not user.mfa_enabled or not user.totp_secret:
        raise HTTPException(409, "Two-step sign-in is not on.")
    if not verify_totp(user.totp_secret, str(body.get("code", ""))):
        raise HTTPException(400, "That code didn't work")
    user.mfa_enabled = False
    user.totp_secret = None
    await audit(db, "auth.mfa_disabled", actor_id=user.id, actor_role=user.role.value)
    await db.commit()
    return UserOut.of(user)


@router.post("/me/delete", status_code=204)
async def delete_account(
    body: DeleteAccountIn, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)
):
    if body.reason == "under_age":
        # Nothing else exists yet for an account this new; rows in other
        # modules cascade with the user.
        await audit(db, "account.deleted", actor_id=user.id, actor_role=user.role.value,
                    target_type="user", target_id=user.id, meta={"reason": "under_age"})
        await db.delete(user)
    else:
        user.status = AccountStatus.pending_deletion
        await audit(db, "account.deletion_requested", actor_id=user.id, actor_role=user.role.value,
                    target_type="user", target_id=user.id)
    await db.commit()
