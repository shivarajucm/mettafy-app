"""Assessment reminders, run by the background jobs (app/jobs.py).

* Recheck: when a check's suggested recheck day comes (guidance.recheck_on),
  one reminder for the person's newest result of that check.
* Safety follow-up: the day after a result with a safety response, one
  gentle message pointing to support. The wording stays discreet, because
  notifications can show on a lock screen.

Both need the `reminders` consent (on unless the person turned it off). Each
is sent at most once per result, and a newer result of the same check
replaces the older one's reminder."""

from datetime import datetime, timedelta

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.i18n import language_for, t
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import User

from . import guidance, registry, wording
from .models import AssessmentResult, AssessmentSession

SAFETY_FOLLOWUP_AFTER = timedelta(hours=20)
SAFETY_FOLLOWUP_WITHIN = timedelta(days=7)  # never a follow-up about something long past
RECHECK_WITHIN = timedelta(days=21)  # a reminder this late after the due day isn't helpful


async def run(db: AsyncSession, at: datetime, *, dry_run: bool = False) -> dict:
    from app.modules.notifications.service import notify

    today = guidance.now_day(at)
    # Newest result per person and check, recent enough to matter (the longest
    # recheck interval plus the reminder window).
    horizon = at - timedelta(days=max(d for pair in guidance.RECHECK_DAYS.values() for d in pair)) - RECHECK_WITHIN
    rows = (await db.execute(
        select(AssessmentResult)
        .distinct(AssessmentResult.user_id, AssessmentResult.instrument_id)
        .where(AssessmentResult.completed_at >= horizon)
        .order_by(AssessmentResult.user_id, AssessmentResult.instrument_id, AssessmentResult.completed_at.desc())
    )).scalars().all()

    def pending(r: AssessmentResult) -> bool:
        if r.safety_flag and r.safety_followup_at is None:
            return True
        due = guidance.recheck_on(r)
        return due is not None and r.recheck_reminded_at is None and due <= today

    latest: dict = {}
    for r in rows:
        ins = registry.get(r.instrument_id)
        if ins is not None and pending(r):
            latest.setdefault(r.user_id, {})[ins.id] = r

    sent = {"recheck": 0, "safety_followup": 0}
    await wording.refresh(db)  # the release gate reads the current wording
    for user_id, by_check in latest.items():
        user = await db.get(User, user_id)
        if user is None or not await has_consent(db, user_id, Purpose.reminders):
            continue
        lang = language_for(user)
        open_ids = set((await db.execute(select(AssessmentSession.instrument_id).where(
            AssessmentSession.user_id == user_id, AssessmentSession.status == "in_progress"))).scalars())
        for iid, r in by_check.items():
            ins = registry.get(iid)
            if (r.safety_flag and r.safety_followup_at is None
                    and SAFETY_FOLLOWUP_AFTER <= at - r.completed_at <= SAFETY_FOLLOWUP_WITHIN):
                sent["safety_followup"] += 1
                if not dry_run:
                    await notify(db, user_id, kind="assess", title=t("assess.followup.title", lang),
                                 body=t("assess.followup.body", lang), route="/help-now")
                    r.safety_followup_at = at
            due = guidance.recheck_on(r)
            if (due is None or due > today or today - due > RECHECK_WITHIN or r.recheck_reminded_at is not None
                    or iid in open_ids or not wording.offered(ins)):
                continue
            sent["recheck"] += 1
            if not dry_run:
                await notify(db, user_id, kind="assess", title=t("assess.recheck.title", lang),
                             body=t("assess.recheck.body", lang), route=f"/assess/{iid}")
                r.recheck_reminded_at = at
    if not dry_run:
        await db.commit()
    return sent
