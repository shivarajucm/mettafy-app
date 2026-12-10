"""Billing: Pro plans (prepaid), demo and Razorpay (mocked, never called for
real) payments, webhooks, consultation pricing and refunds, the insights
gate, admin settings, and what is never behind Pro."""

import base64
import hashlib
import hmac
import json
import uuid
from datetime import timedelta

import httpx
import pytest

from app.core.db import SessionLocal, utcnow
from app.modules.billing import service as svc

from .test_care import make_pro, slot_after

KEY_SECRET = "test_secret_abc"
WEBHOOK_SECRET = "whsec_test_123"


# ── helpers ─────────────────────────────────────────────────────────────────


class FakeRazorpay:
    """A mock transport answering like Razorpay's REST API; records calls."""

    def __init__(self):
        self.calls: list[tuple[str, str, dict | None]] = []
        self.n = 0
        self.payments: dict[str, list] = {}

    def handler(self, request: httpx.Request) -> httpx.Response:
        url = str(request.url)
        assert url.startswith("https://api.razorpay.com/v1/")
        expect = "Basic " + base64.b64encode(f"rzp_test_fake:{KEY_SECRET}".encode()).decode()
        assert request.headers["authorization"] == expect
        body_in = json.loads(request.content) if request.content else None
        self.calls.append((request.method, url, body_in))
        path = url.removeprefix("https://api.razorpay.com/v1")
        self.n += 1
        if request.method == "POST" and path == "/orders":
            body = {"id": f"order_fake{uuid.uuid4().hex[:10]}", "amount": body_in["amount"], "currency": "INR"}
        elif request.method == "POST" and path.endswith("/refund"):
            body = {"id": f"rfnd_fake{uuid.uuid4().hex[:10]}", "amount": body_in["amount"]}
        elif request.method == "GET" and path.endswith("/payments"):
            body = {"items": self.payments.get(path.split("/")[2], [])}
        else:
            return httpx.Response(404, json={"error": "nope"})
        return httpx.Response(200, json=body)


@pytest.fixture
def razorpay(monkeypatch):
    from app.core.config import settings

    monkeypatch.setattr(settings, "razorpay_key_id", "rzp_test_fake")
    monkeypatch.setattr(settings, "razorpay_key_secret", KEY_SECRET)
    monkeypatch.setattr(settings, "razorpay_webhook_secret", WEBHOOK_SECRET)
    fake = FakeRazorpay()
    monkeypatch.setattr(svc, "_http", lambda: httpx.AsyncClient(transport=httpx.MockTransport(fake.handler)))
    return fake


@pytest.fixture(autouse=True)
def no_network(monkeypatch, request):
    """Outside the razorpay fixture, any call to Razorpay fails the test."""
    if "razorpay" in request.fixturenames:
        return

    def boom(*_a, **_kw):
        raise AssertionError("Razorpay must never be called in demo mode or tests")

    monkeypatch.setattr(svc, "_http", boom)


def sign(order_id: str, payment_id: str) -> str:
    return hmac.new(KEY_SECRET.encode(), f"{order_id}|{payment_id}".encode(), hashlib.sha256).hexdigest()


def hook(body: dict) -> tuple[bytes, dict]:
    raw = json.dumps(body).encode()
    sig = hmac.new(WEBHOOK_SECRET.encode(), raw, hashlib.sha256).hexdigest()
    return raw, {"X-Razorpay-Signature": sig, "Content-Type": "application/json"}


async def demo_pro(client, h, plan="monthly"):
    co = (await client.post("/billing/checkout", json={"plan": plan}, headers=h)).json()
    assert co["provider"] == "demo" and co["demo_label"] == "Demo payment — no money moves"
    r = await client.post(f"/billing/demo/{co['order_id']}", json={"outcome": "success"}, headers=h)
    assert r.status_code == 200, r.text
    return r.json()


async def audit_actions(target_id: str) -> list[str]:
    from sqlalchemy import select

    from app.core.audit import AuditEntry

    async with SessionLocal() as s:
        rows = (await s.execute(select(AuditEntry.action).where(AuditEntry.target_id == target_id)
                                .order_by(AuditEntry.id))).scalars().all()
    return list(rows)


# ── pricing math ────────────────────────────────────────────────────────────


def test_consultation_pricing_breakdown():
    q = svc.quote(1500, 2000, 1500, True)
    assert (q["list_fee"], q["discount"], q["member_pays"]) == (1500, 225, 1275)
    assert (q["platform_fee"], q["professional_payout"], q["mettafy_net"]) == (300, 1200, 75)
    # The professional's payout is the same with or without the Pro discount.
    assert svc.quote(1500, 2000, 1500, False)["professional_payout"] == 1200
    assert svc.quote(1500, 2000, 1500, False)["member_pays"] == 1500
    # Rounded to whole rupees in the member's favour: 15% of 1,250 = 187.5 -> 188 off.
    assert svc.quote(1250, 2000, 1500, True)["member_pays"] == 1062
    # The discount never exceeds the platform fee.
    q = svc.quote(999, 1500, 1500, True)
    assert q["discount"] <= q["platform_fee"] and q["mettafy_net"] >= 0


# ── Pro through the demo gateway ────────────────────────────────────────────


async def test_demo_upgrade_renew_cancel_and_lazy_expiry(client, make_user):
    uid, h = await make_user()
    plans = (await client.get("/billing/plans", headers=h)).json()
    yearly = next(p for p in plans["plans"] if p["code"] == "yearly")
    assert [p["price_inr"] for p in plans["plans"]] == [299, 2499]
    assert yearly["saving_inr"] == 299 * 12 - 2499
    assert "Crisis help is always free" in plans["safety_note"]
    me = (await client.get("/billing/me", headers=h)).json()
    assert me["plan"] == "free" and me["payment_mode"] == "demo" and me["entitlements"]["pro"] is False

    # A failed payment changes nothing.
    co = (await client.post("/billing/checkout", json={"plan": "monthly"}, headers=h)).json()
    assert co["amount"] == 29_900 and co["currency"] == "INR" and co["key_id"] is None
    r = (await client.post(f"/billing/demo/{co['order_id']}", json={"outcome": "failed"}, headers=h)).json()
    assert r["order"]["status"] == "failed" and r["billing"]["plan"] == "free"

    me = (await demo_pro(client, h))["billing"]
    assert me["plan"] == "pro" and me["entitlements"]["insight_ranges"][-1] == "quarter"
    end1 = me["subscription"]["current_period_end"]
    # Renewing early adds a month to the current end, not to today.
    me = (await demo_pro(client, h))["billing"]
    end2 = me["subscription"]["current_period_end"]
    assert end2 > end1 and me["subscription"]["auto_renew"] is False
    from datetime import datetime
    assert (datetime.fromisoformat(end2) - utcnow()).days >= 58

    # Cancel: no renewal, Pro stays until the period ends.
    r = await client.post("/billing/cancel", headers=h)
    assert r.status_code == 200 and r.json()["plan"] == "pro"
    assert r.json()["subscription"]["status"] == "cancelled" and r.json()["subscription"]["cancel_at_period_end"]
    assert (await client.post("/billing/cancel", headers=h)).status_code == 409

    # Past the end: expired on the next read.
    from app.modules.billing.models import Subscription
    from sqlalchemy import update
    async with SessionLocal() as s:
        await s.execute(update(Subscription).where(Subscription.user_id == uid)
                        .values(current_period_end=utcnow() - timedelta(minutes=1)))
        await s.commit()
    me = (await client.get("/billing/me", headers=h)).json()
    assert me["plan"] == "free" and me["subscription"]["status"] == "expired"

    receipts = (await client.get("/billing/orders", headers=h)).json()["items"]
    assert sorted(o["status"] for o in receipts) == ["failed", "paid", "paid"]
    assert all("card" not in json.dumps(o) for o in receipts)
    # Every payment and subscription change is audited.
    paid = next(o for o in receipts if o["status"] == "paid")
    assert "billing.order.paid" in await audit_actions(paid["id"])


async def test_pending_demo_payment_then_check(client, make_user):
    _, h = await make_user()
    co = (await client.post("/billing/checkout", json={"plan": "yearly"}, headers=h)).json()
    r = (await client.post(f"/billing/demo/{co['order_id']}", json={"outcome": "pending"}, headers=h)).json()
    assert r["order"]["status"] == "pending" and r["billing"]["plan"] == "free"
    r = (await client.post(f"/billing/orders/{co['order_id']}/check", headers=h)).json()
    assert r["order"]["status"] == "paid" and r["billing"]["plan"] == "pro"
    # Someone else's order is not visible.
    _, other = await make_user()
    assert (await client.post(f"/billing/demo/{co['order_id']}", json={"outcome": "success"},
                              headers=other)).status_code == 404


async def test_only_members_buy_pro(client, make_user):
    _, ph = await make_user(role="professional")
    assert (await client.post("/billing/checkout", json={"plan": "monthly"}, headers=ph)).status_code == 403
    assert (await client.get("/billing/plans")).status_code == 401


# ── Razorpay (mocked) ───────────────────────────────────────────────────────


async def test_razorpay_checkout_verify_and_webhooks(client, make_user, razorpay):
    _, h = await make_user()
    co = (await client.post("/billing/checkout", json={"plan": "monthly"}, headers=h)).json()
    assert co["provider"] == "razorpay" and co["key_id"] == "rzp_test_fake" and co["demo"] is False
    assert co["order_id"].startswith("order_fake") and co["amount"] == 29_900
    assert co["prefill"]["email"].endswith("@mettafy.test")
    method, url, body = razorpay.calls[-1]
    assert (method, url) == ("POST", "https://api.razorpay.com/v1/orders")
    assert body["amount"] == 29_900 and body["currency"] == "INR"

    # Demo answers are refused once Razorpay is on.
    assert (await client.post(f"/billing/demo/{co['order_id']}", json={"outcome": "success"},
                              headers=h)).status_code == 409
    # A forged signature is refused.
    bad = await client.post("/billing/verify", json={"order_id": co["order_id"], "payment_id": "pay_1",
                                                     "signature": "0" * 64}, headers=h)
    assert bad.status_code == 400
    assert (await client.get("/billing/me", headers=h)).json()["plan"] == "free"
    ok = await client.post("/billing/verify", json={"order_id": co["order_id"], "payment_id": "pay_1",
                                                    "signature": sign(co["order_id"], "pay_1")}, headers=h)
    assert ok.status_code == 200 and ok.json()["billing"]["plan"] == "pro"
    end = ok.json()["billing"]["period_end"]

    # The webhook for the same payment arrives later: nothing changes twice.
    captured = {"event": "payment.captured", "payload": {"payment": {"entity": {
        "id": "pay_1", "order_id": co["order_id"], "status": "captured"}}}}
    raw, hdr = hook(captured)
    r = await client.post("/billing/webhook", content=raw, headers=hdr)
    assert r.status_code == 200 and r.json()["status"] == "duplicate"
    assert (await client.get("/billing/me", headers=h)).json()["period_end"] == end
    # A bad signature is rejected; no sign-in is needed for a good one.
    assert (await client.post("/billing/webhook", content=raw,
                              headers={"X-Razorpay-Signature": "x"})).status_code == 400

    # A second order, paid only through the webhook.
    co2 = (await client.post("/billing/checkout", json={"plan": "yearly"}, headers=h)).json()
    failed = {"event": "payment.failed", "payload": {"payment": {"entity": {
        "id": "pay_2", "order_id": co2["order_id"], "status": "failed"}}}}
    raw, hdr = hook(failed)
    assert (await client.post("/billing/webhook", content=raw, headers=hdr)).json()["status"] == "ok"
    raw, hdr = hook({"event": "payment.captured", "payload": {"payment": {"entity": {
        "id": "pay_3", "order_id": co2["order_id"], "status": "captured"}}}})
    assert (await client.post("/billing/webhook", content=raw, headers=hdr)).json()["status"] == "ok"
    assert (await client.post("/billing/webhook", content=raw, headers=hdr)).json()["status"] == "duplicate"
    me = (await client.get("/billing/me", headers=h)).json()
    assert me["period_end"] > end and me["subscription"]["plan"] == "yearly"
    # refund.processed marks the order refunded, once.
    raw, hdr = hook({"event": "refund.processed", "payload": {"refund": {"entity": {
        "id": "rfnd_9", "payment_id": "pay_3"}}}})
    assert (await client.post("/billing/webhook", content=raw, headers=hdr)).json()["status"] == "ok"
    assert (await client.post("/billing/webhook", content=raw, headers=hdr)).json()["status"] == "duplicate"
    items = (await client.get("/billing/orders", headers=h)).json()["items"]
    assert next(o for o in items if o["order_id"] == co2["order_id"])["status"] == "refunded"


async def test_live_key_refused_outside_production(client, make_user, monkeypatch):
    from app.core.config import settings

    monkeypatch.setattr(settings, "razorpay_key_id", "rzp_live_abc")
    monkeypatch.setattr(settings, "razorpay_key_secret", "secret")
    assert svc.payment_mode() == "misconfigured"
    _, h = await make_user()
    r = await client.post("/billing/checkout", json={"plan": "monthly"}, headers=h)
    assert r.status_code == 503 and "Nothing has been charged" in r.json()["detail"]
    monkeypatch.setattr(settings, "env", "production")
    assert svc.payment_mode() == "razorpay"


# ── consultations ───────────────────────────────────────────────────────────


async def test_pro_discount_on_booking_and_refund_on_cancel(client, make_user):
    pro_id, ph, slug = await make_pro(make_user)
    _, h = await make_user()
    # Free: full fee, with a gentle hint of the Pro saving.
    q = (await client.get("/billing/quote", params={"fee_inr": 1500}, headers=h)).json()
    assert q == {"list_fee_inr": 1500, "pro_saving_inr": 0, "you_pay_inr": 1500, "pro": False,
                 "save_with_pro_inr": 225}
    start = await slot_after(client, h, slug, 48)
    a = (await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=h)).json()
    assert a["pricing"]["you_pay_inr"] == 1500 and a["pricing"]["save_with_pro_inr"] == 225
    assert "payout_inr" not in a
    await client.post(f"/care/appointments/{a['id']}/cancel", headers=h)

    await demo_pro(client, h)
    start = await slot_after(client, h, slug, 50)
    a = (await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=h)).json()
    assert a["fee_inr"] == 1500
    assert a["pricing"] == {"list_fee_inr": 1500, "pro_saving_inr": 225, "you_pay_inr": 1275, "pro": True}
    paid = (await client.post(f"/care/appointments/{a['id']}/payment", json={"outcome": "success"},
                              headers=h)).json()
    assert paid["status"] == "upcoming" and paid["payment_state"] == "paid"
    order = next(o for o in (await client.get("/billing/orders", headers=h)).json()["items"]
                 if o["reference"] == a["id"])
    assert order["purpose"] == "consultation" and order["amount_paise"] == 127_500 and order["status"] == "paid"
    # The professional sees their full payout, and nothing about the member's plan.
    pro_view = next(x for x in (await client.get("/professional/appointments", headers=ph)).json()
                    if x["id"] == a["id"])
    assert pro_view["payout_inr"] == 1200 and pro_view["fee_inr"] == 1500
    assert not {"pricing", "pro", "pro_saving_inr", "you_pay_inr"} & set(pro_view)
    # Free cancellation refunds the order.
    r = (await client.post(f"/care/appointments/{a['id']}/cancel", headers=h)).json()
    assert r["refund"] is True and r["payment_state"] == "refunded"
    order = next(o for o in (await client.get("/billing/orders", headers=h)).json()["items"]
                 if o["reference"] == a["id"])
    assert order["status"] == "refunded"


async def test_consultation_through_razorpay_and_refund_api(client, make_user, razorpay):
    _, _, slug = await make_pro(make_user)
    _, h = await make_user()
    start = await slot_after(client, h, slug, 48)
    a = (await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=h)).json()
    # The demo outcome endpoint is off with keys set.
    assert (await client.post(f"/care/appointments/{a['id']}/payment", json={"outcome": "success"},
                              headers=h)).status_code == 409
    co = (await client.post(f"/care/appointments/{a['id']}/checkout", headers=h)).json()
    assert co["provider"] == "razorpay" and co["amount"] == 150_000 and co["appointment"] == a["id"]
    # Asking again before paying reuses the same order.
    again = (await client.post(f"/care/appointments/{a['id']}/checkout", headers=h)).json()
    assert again["order_id"] == co["order_id"]
    # "Check again" asks Razorpay for the order's payments.
    razorpay.payments[co["order_id"]] = [{"id": "pay_c1", "status": "captured"}]
    r = (await client.post(f"/care/appointments/{a['id']}/payment/check", headers=h)).json()
    assert r["status"] == "upcoming" and r["payment_state"] == "paid"
    # verify afterwards is harmless (idempotent).
    v = await client.post("/billing/verify", json={"order_id": co["order_id"], "payment_id": "pay_c1",
                                                   "signature": sign(co["order_id"], "pay_c1")}, headers=h)
    assert v.status_code == 200 and v.json()["order"]["status"] == "paid"
    r = (await client.post(f"/care/appointments/{a['id']}/cancel", headers=h)).json()
    assert r["refund"] is True
    method, url, body = razorpay.calls[-1]
    assert (method, url) == ("POST", "https://api.razorpay.com/v1/payments/pay_c1/refund")
    assert body["amount"] == 150_000


# ── the gate, and what is never gated ───────────────────────────────────────


async def test_quarter_insights_need_pro(client, make_user):
    _, h = await make_user()
    r = await client.put("/consents/trends", json={"granted": True}, headers=h)
    assert r.status_code == 200
    for path, key in (("/insights/overview", "range"), ("/insights/report", "period"),
                      ("/insights/report/export", "period"), ("/insights/metrics/mood", "range")):
        r = await client.get(path, params={key: "quarter"}, headers=h)
        assert r.status_code == 402, (path, r.text)
        assert r.json()["upgrade"] is True and "Pro" in r.json()["detail"]
        assert (await client.get(path, params={key: "week"}, headers=h)).status_code == 200
        assert (await client.get(path, params={key: "month"}, headers=h)).status_code == 200
    await demo_pro(client, h)
    assert (await client.get("/insights/overview", params={"range": "quarter"}, headers=h)).status_code == 200
    assert (await client.get("/insights/report", params={"period": "quarter"}, headers=h)).status_code == 200


async def test_never_gated_for_a_free_account(client, make_user):
    """Crisis help, safety resources, check-ins, existing appointments and
    data export/deletion work on Free."""
    from .test_care import insert_appointment

    uid, h = await make_user()
    assert (await client.get("/billing/me", headers=h)).json()["plan"] == "free"
    r = await client.get("/safety/resources")  # no sign-in, no plan
    assert r.status_code == 200 and r.json()["resources"]
    r = await client.post("/checkins", json={"mood": 2, "note": "I want to end my life"}, headers=h)
    assert r.status_code in (200, 201) and r.json()["safety"]["tier"] == 1
    for path in ("/privacy/holdings", "/privacy/retention", "/privacy/grants", "/privacy/deletion",
                 "/privacy/preferences", "/privacy/exports", "/privacy/plan"):
        assert (await client.get(path, headers=h)).status_code == 200, path
    assert (await client.post("/privacy/exports", json={}, headers=h)).status_code in (200, 202)
    plan = (await client.get("/privacy/plan", headers=h)).json()
    assert plan["plan"] == "free" and plan["safety_always_free"] is True and plan["premium"]["available"]
    pro_id, _, _ = await make_pro(make_user)
    code = await insert_appointment(uid, pro_id, utcnow() + timedelta(days=3))
    a = (await client.get(f"/care/appointments/{code}", headers=h)).json()
    assert a["status"] == "upcoming" and a["pricing"]["you_pay_inr"] == 1500


# ── admin ───────────────────────────────────────────────────────────────────


async def test_admin_settings_validation_and_summary(client, make_user):
    _, ah = await make_user(role="admin")
    _, h = await make_user()
    assert (await client.get("/billing/admin/settings", headers=h)).status_code == 403
    s = (await client.get("/billing/admin/settings", headers=ah)).json()
    assert s["platform_fee_rate"] == 0.2 and s["pro_discount_rate"] == 0.15
    r = await client.put("/billing/admin/settings", json={"pro_discount_rate": 0.25}, headers=ah)
    assert r.status_code == 422 and "platform fee" in r.json()["detail"]
    r = await client.put("/billing/admin/settings", json={"yearly_inr": 9999}, headers=ah)
    assert r.status_code == 422
    r = await client.put("/billing/admin/settings", json={"monthly_inr": 349, "platform_fee_rate": 0.25,
                                                         "pro_discount_rate": 0.2}, headers=ah)
    assert r.status_code == 200 and r.json()["plans"][0]["price_paise"] == 34_900
    assert (await client.get("/billing/plans", headers=h)).json()["plans"][0]["price_inr"] == 349
    assert (await client.get("/billing/quote", params={"fee_inr": 1000}, headers=h)).json()[
        "save_with_pro_inr"] == 200
    assert "admin.billing.settings_changed" in await audit_actions("billing")
    # Put the defaults back for the other tests.
    await client.put("/billing/admin/settings", json={"monthly_inr": 299, "platform_fee_rate": 0.2,
                                                     "pro_discount_rate": 0.15}, headers=ah)
    summary = (await client.get("/billing/admin/summary", headers=ah)).json()
    assert summary["active_pro"]["display"] == "fewer than 20" and summary["active_pro"]["value"] is None
    assert summary["revenue"]["subscriptions_inr"] >= 0 and "notice" in summary
    assert "email" not in json.dumps(summary)


async def test_admin_orders_and_refunds(client, make_user):
    from sqlalchemy import select, update

    from app.modules.billing.models import Order
    from app.modules.identity.models import User

    _, ah = await make_user(role="admin")
    uid, h = await make_user()
    assert (await client.get("/billing/admin/orders", headers=h)).status_code == 403
    assert (await client.get("/billing/admin/refunds", headers=h)).status_code == 403
    paid = (await demo_pro(client, h))["order"]
    # An abandoned checkout is hidden unless asked for.
    abandoned = (await client.post("/billing/checkout", json={"plan": "yearly"}, headers=h)).json()
    async with SessionLocal() as s:
        email = await s.scalar(select(User.email).where(User.id == uid))

    r = (await client.get("/billing/admin/orders", params={"q": email}, headers=ah)).json()
    assert [o["id"] for o in r["items"]] == [paid["id"]]
    o = r["items"][0]
    assert o["status"] == "paid" and o["purpose"] == "subscription" and o["user_id"] == str(uid)
    assert o["amount_paise"] == 29_900 and o["payment_id"] and o["refund_id"] is None
    assert o["member"] != email and o["member"].endswith(email.split("@")[1])
    assert email not in json.dumps(r) and r["counts"]["paid"] >= 1
    r = (await client.get("/billing/admin/orders", params={"q": email, "status": "created"}, headers=ah)).json()
    assert [x["order_id"] for x in r["items"]] == [abandoned["order_id"]]
    r = (await client.get("/billing/admin/orders", params={"q": paid["order_id"]}, headers=ah)).json()
    assert [x["id"] for x in r["items"]] == [paid["id"]]
    assert (await client.get("/billing/admin/orders", params={"status": "nope"}, headers=ah)).status_code == 422

    async with SessionLocal() as s:
        await s.execute(update(Order).where(Order.receipt == paid["id"]).values(
            status="refunded", refunded_at=utcnow(), provider_refund_id="rfnd_test_1"))
        await s.commit()
    r = (await client.get("/billing/admin/refunds", params={"q": email}, headers=ah)).json()
    assert [(x["id"], x["status"], x["refund_id"]) for x in r["items"]] == [(paid["id"], "refunded", "rfnd_test_1")]
    assert r["items"][0]["refunded_at"]


async def test_professional_cancellation_refunds_the_member(client, make_user):
    pro_id, ph, slug = await make_pro(make_user)
    _, h = await make_user()
    start = await slot_after(client, h, slug, 48)
    a = (await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=h)).json()
    await client.post(f"/care/appointments/{a['id']}/payment", json={"outcome": "success"}, headers=h)
    r = await client.patch(f"/professional/appointments/{a['id']}", json={"status": "cancelled"}, headers=ph)
    assert r.status_code == 200
    order = next(o for o in (await client.get("/billing/orders", headers=h)).json()["items"]
                 if o["reference"] == a["id"])
    assert order["status"] == "refunded"


# ── renewal reminders, expiry and the hourly job ───────────────────────────


@pytest.fixture
def purge_calls(monkeypatch):
    """The privacy purge, replaced: records each call."""
    from app.modules.privacy import service as privacy

    calls: list = []

    async def fake(db, now=None, *, dry_run=False):
        calls.append((now, dry_run))
        return {"deleted": 0, "would_delete": 0, "dry_run": dry_run}

    monkeypatch.setattr(privacy, "purge_due", fake)
    return calls


async def set_period_end(uid, delta: timedelta):
    from sqlalchemy import update

    from app.modules.billing.models import Subscription

    async with SessionLocal() as s:
        await s.execute(update(Subscription).where(Subscription.user_id == uid)
                        .values(current_period_end=utcnow() + delta))
        await s.commit()


async def billing_notes(client, h) -> list[dict]:
    items = (await client.get("/notifications", headers=h)).json()["items"]
    return [n for n in items if n["route"] and n["route"].startswith("/settings/subscription")]


async def test_reminders_7d_1d_ended_each_once_and_expiry_by_job(client, make_user, purge_calls):
    from app import jobs

    uid, h = await make_user()
    await demo_pro(client, h, "yearly")
    await set_period_end(uid, timedelta(days=6))
    for _ in range(2):
        out = await jobs.run_once()
        assert out["skipped"] is False and out["errors"] == []
    notes = await billing_notes(client, h)
    assert len(notes) == 1
    end = (utcnow() + timedelta(days=6)).astimezone(svc.IST)
    assert notes[0]["title"] == f"Your Pro plan ends on {end.day} {end.strftime('%b')}"
    assert "Renew to keep 15% off consultations" in notes[0]["body"]
    assert notes[0]["route"] == "/settings/subscription?plan=yearly"
    assert "crisis" not in json.dumps(notes).lower()

    await set_period_end(uid, timedelta(hours=20))
    await jobs.run_once()
    await jobs.run_once()
    notes = await billing_notes(client, h)
    assert len(notes) == 2 and notes[0]["title"] == "Your Pro plan ends tomorrow"

    # Ended: the job expires it (not a read), audited, then says so once.
    await set_period_end(uid, -timedelta(minutes=1))
    out = await jobs.run_once()
    assert out["billing"]["expired"] >= 1 and out["billing"]["reminders"]["ended"] >= 1
    await jobs.run_once()
    from app.modules.billing.models import Subscription
    async with SessionLocal() as s:
        sub = await s.scalar(__import__("sqlalchemy").select(Subscription).where(Subscription.user_id == uid))
    assert sub.status == "expired"
    assert "billing.subscription.expired" in await audit_actions(str(sub.id))
    notes = await billing_notes(client, h)
    assert len(notes) == 3 and notes[0]["title"] == "Your Pro plan has ended"
    assert "nothing you've saved is lost" in notes[0]["body"]
    assert len(purge_calls) == 6


async def test_no_reminder_after_early_renewal(client, make_user, purge_calls):
    from app import jobs

    uid, h = await make_user()
    await demo_pro(client, h)
    await set_period_end(uid, timedelta(days=6))
    await jobs.run_once()
    assert len(await billing_notes(client, h)) == 1
    await demo_pro(client, h)  # renews early: a month on top of the current end
    await jobs.run_once()
    assert len(await billing_notes(client, h)) == 1
    me = (await client.get("/billing/me", headers=h)).json()
    assert me["plan"] == "pro" and me["subscription"]["status"] == "active"


async def test_reminder_wording_uses_configured_discount_and_cancel(client, make_user, purge_calls):
    from app import jobs

    _, ah = await make_user(role="admin")
    uid, h = await make_user()
    await demo_pro(client, h)
    assert (await client.post("/billing/cancel", headers=h)).status_code == 200
    r = await client.put("/billing/admin/settings", json={"pro_discount_rate": 0.18}, headers=ah)
    assert r.status_code == 200
    try:
        await set_period_end(uid, timedelta(days=5))
        await jobs.run_once()
    finally:
        await client.put("/billing/admin/settings", json={"pro_discount_rate": 0.15}, headers=ah)
    (note,) = await billing_notes(client, h)
    assert note["title"].endswith(", as you chose")
    assert "18% off consultations" in note["body"]


async def test_job_lock_prevents_a_double_run(client, make_user, purge_calls):
    import asyncio

    from sqlalchemy import text

    from app import jobs
    from app.core.db import engine

    uid, h = await make_user()
    await demo_pro(client, h)
    await set_period_end(uid, timedelta(days=3))
    async with engine.connect() as other:  # another API process mid-run
        assert await other.scalar(text("SELECT pg_try_advisory_lock(:k)"), {"k": jobs.LOCK_KEY})
        assert (await jobs.run_once())["skipped"] is True
        await other.execute(text("SELECT pg_advisory_unlock(:k)"), {"k": jobs.LOCK_KEY})
        await other.commit()
    assert await billing_notes(client, h) == []
    a, b = await asyncio.gather(jobs.run_once(), jobs.run_once())
    assert not (a["skipped"] and b["skipped"])
    assert len(await billing_notes(client, h)) == 1


async def test_one_failing_task_never_stops_the_other(client, make_user, purge_calls, monkeypatch):
    from app import jobs

    async def boom(*_a, **_kw):
        raise RuntimeError("billing broke")

    monkeypatch.setattr(svc, "run_billing_job", boom)
    out = await jobs.run_once()
    assert out["errors"] == ["billing"] and out["billing"] is None
    assert len(purge_calls) == 1 and out["privacy"]["dry_run"] is False
    assert jobs.enabled() is False  # never loops under pytest


async def test_admin_runs_jobs(client, make_user, purge_calls):
    _, ah = await make_user(role="admin")
    _, h = await make_user()
    assert (await client.post("/billing/admin/jobs/run", json={}, headers=h)).status_code == 403
    uid, mh = await make_user()
    await demo_pro(client, mh)
    await set_period_end(uid, timedelta(days=4))
    r = await client.post("/billing/admin/jobs/run", json={"dry_run": True}, headers=ah)
    assert r.status_code == 200, r.text
    assert r.json()["dry_run"] is True and r.json()["billing"]["reminders"]["ends_7d"] >= 1
    assert purge_calls[-1][1] is True
    assert await billing_notes(client, mh) == []  # a dry run sends nothing
    r = (await client.post("/billing/admin/jobs/run", json={"dry_run": False}, headers=ah)).json()
    assert r["billing"]["reminders"]["ends_7d"] >= 1
    assert len(await billing_notes(client, mh)) == 1
    assert "admin.jobs.run" in await audit_actions("hourly")


# ── Pro ending around a booking ─────────────────────────────────────────────


async def test_pro_ending_before_session_and_reprice_at_payment(client, make_user):
    _, _, slug = await make_pro(make_user)
    uid, h = await make_user()
    await demo_pro(client, h)
    await set_period_end(uid, timedelta(hours=24))
    start = await slot_after(client, h, slug, 48)
    q = (await client.get("/billing/quote", params={"fee_inr": 1500, "start": start}, headers=h)).json()
    assert q["pro"] is True and q["pro_ends_before_session"] is True and q["pro_period_end"]
    a = (await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=h)).json()
    assert a["pricing"]["you_pay_inr"] == 1275 and a["pricing"]["pro_ends_before_session"] is True
    assert a["pricing"]["pro_period_end"]

    # Pro ends before the member pays: the price is worked out again.
    await set_period_end(uid, -timedelta(minutes=1))
    paid = (await client.post(f"/care/appointments/{a['id']}/payment", json={"outcome": "success"},
                              headers=h)).json()
    assert paid["payment_state"] == "paid"
    assert paid["pricing"]["you_pay_inr"] == 1500 and paid["pricing"]["pro"] is False
    order = next(o for o in (await client.get("/billing/orders", headers=h)).json()["items"]
                 if o["reference"] == a["id"])
    assert order["amount_paise"] == 150_000
    assert "care.appointment.repriced" in await audit_actions(a["id"])


async def test_admin_summary_ending_and_expired_counts(client, make_user, monkeypatch):
    from app.modules.billing import router as billing_router

    _, ah = await make_user(role="admin")
    uid, h = await make_user()
    await demo_pro(client, h)
    await set_period_end(uid, timedelta(days=2))
    uid2, h2 = await make_user()
    await demo_pro(client, h2)
    await set_period_end(uid2, -timedelta(days=3))
    s = (await client.get("/billing/admin/summary", headers=ah)).json()
    for key in ("ending_7_days", "expired_last_30_days"):
        assert s[key] == {"value": None, "suppressed": True, "display": "fewer than 20"}
    monkeypatch.setattr(billing_router, "K_MIN", 1)
    s = (await client.get("/billing/admin/summary", headers=ah)).json()
    assert s["ending_7_days"]["value"] >= 1 and s["expired_last_30_days"]["value"] >= 1
    assert "email" not in json.dumps(s)
