"""Demo care data (from the app's former fixtures): five verified
professionals, Dr. Ananya Rao's availability (first open slot Thu 10 Dec,
6:30 pm IST), Maya's appointments, eight more clients for Dr. Rao with
mixed sharing states, care plans and message threads. Clinical notes and
workspace audit live in the professional module's seed."""

from datetime import date, datetime

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.config import settings
from app.core.security import hash_password
from app.modules.consent.models import ConsentRecord, Purpose
from app.modules.identity.models import Role, User

from .models import (
    Appointment,
    AvailabilityException,
    AvailabilityRule,
    CarePlan,
    CarePlanGoal,
    CarePlanTask,
    Message,
    ProfessionalProfile,
    Relationship,
    SharingGrant,
)
from .service import IST

ORDER = 30


def t(m: int, d: int, h: int = 0, mi: int = 0) -> datetime:
    return datetime(2027 if m <= 2 else 2026, m, d, h, mi, tzinfo=IST)


def dd(m: int, d: int) -> date:
    return date(2027 if m <= 2 else 2026, m, d)


def hm(h: int, m: int = 0) -> int:
    return h * 60 + m


PROS = [
    dict(key="ananya", slug="ananya-rao", kind="psychiatrist", credentials="MD",
         languages=["English", "Hindi", "Kannada"], fee=1500, exp=12, focus=["Sleep", "Anxiety", "Mood"],
         bio="Consultant psychiatrist with twelve years in adult mental health. Works with sleep difficulties, "
             "anxiety and low mood, and believes a good first conversation is mostly listening.",
         modes=["video", "in_person"], rating=4.9, reviews=128, gender="woman", city="Bengaluru",
         registration="NMC Reg. [REGISTRATION NUMBER]", verified_on=dd(11, 12), notice=12),
    dict(key="rahul", name="Rahul Iyer", first="Rahul", slug="rahul-iyer", kind="clinical_psychologist",
         credentials="M.Phil Clinical Psychology", languages=["English", "Tamil"], fee=1200, exp=8,
         focus=["Stress", "Work", "CBT"],
         bio="Clinical psychologist using CBT and ACT. Most of his work is with people managing work stress and worry.",
         registration="RCI Reg. [REGISTRATION NUMBER]", modes=["video", "audio"], rating=4.8, reviews=86,
         gender="man", city="Bengaluru", verified_on=dd(10, 3), notice=2,
         week={0: [(11, 0), (14, 0)], 1: [(11, 0), (16, 0), (18, 0)], 2: [(11, 0), (16, 0), (18, 0)],
               3: [(11, 0), (16, 0), (18, 0)], 4: [(11, 0), (16, 0)]}),
    dict(key="sara", name="Sara Thomas", first="Sara", slug="sara-thomas", kind="counsellor",
         credentials="MA Counselling", languages=["English", "Malayalam", "Hindi"], fee=800, exp=5,
         focus=["Relationships", "Loneliness", "Adjustment"],
         bio="Counsellor offering a calm, practical space to talk. Not a clinician: will refer on when a clinical "
             "assessment is needed.",
         registration="Counsellor · verified training", modes=["video", "chat"], rating=4.9, reviews=54,
         gender="woman", city="Bengaluru", verified_on=dd(9, 21), notice=2,
         week={6: [(20, 0)], 0: [(19, 0), (20, 0), (21, 0)], 2: [(19, 0), (20, 0), (21, 0)],
               4: [(19, 0), (20, 0)], 5: [(19, 0), (20, 0), (21, 0)]}),
    dict(key="vikram", name="Dr. Vikram Nair", first="Vikram", slug="vikram-nair", kind="psychiatrist",
         credentials="MD, DPM", languages=["English", "Hindi"], fee=2000, exp=18,
         focus=["Mood", "Bipolar care", "Medication review"],
         bio="Senior psychiatrist with a focus on mood disorders and long-term care.",
         registration="NMC Reg. [REGISTRATION NUMBER]", modes=["video", "in_person"], rating=4.7, reviews=211,
         gender="man", city="Mumbai", verified_on=dd(11, 8), notice=2,
         week={0: [(9, 30), (11, 0)], 2: [(9, 30)], 4: [(17, 0)]}),
    dict(key="meera", name="Meera Das", first="Meera", slug="meera-das", kind="counselling_psychologist",
         credentials="MSc Counselling Psychology", languages=["English", "Bengali", "Hindi"], fee=1000, exp=6,
         focus=["Grief", "Self-esteem", "Stress"],
         bio="Counselling psychologist working with grief, transitions and stress.",
         registration="RCI Reg. [REGISTRATION NUMBER]", modes=["video", "audio", "chat"], rating=4.8, reviews=73,
         gender="woman", city="Kolkata", verified_on=dd(10, 30), notice=2,
         week={2: [(17, 0), (18, 0)], 3: [(17, 0)], 5: [(11, 0), (12, 0)]}),
]

# Dr. Rao's weekly hours (Mon=0) and time off.
ANANYA_WEEK = {
    0: [(hm(9, 30), hm(13)), (hm(16), hm(20))],
    1: [(hm(9, 30), hm(13)), (hm(16), hm(20))],
    2: [(hm(9, 30), hm(13))],
    3: [(hm(17, 30), hm(21, 30))],
    4: [(hm(14), hm(18))],
    5: [(hm(10), hm(13))],
    6: [(hm(18), hm(21, 30))],
}
ANANYA_OFF = [
    (dd(12, 7), None, None, "Hospital clinic"),
    (dd(12, 8), None, None, "Hospital clinic"),
    (dd(12, 9), None, None, "Hospital clinic"),
    (dd(12, 10), hm(17), hm(18, 30), "Hospital clinic"),
    (dd(12, 25), None, None, "Christmas Day"),
    (dd(12, 31), hm(14), hm(20), "Leave"),
    (dd(1, 1), None, None, "New Year’s Day"),
]
OFFERINGS = [
    {"type": "initial", "fee_inr": 2000, "modes": ["video", "in_person"], "enabled": True},
    {"type": "follow_up", "fee_inr": 1500, "modes": ["video", "in_person"], "enabled": True},
    {"type": "review", "fee_inr": 800, "modes": ["video", "audio", "in_person"], "enabled": True},
    {"type": "brief", "fee_inr": 1000, "modes": ["video", "audio"], "enabled": False},
]
CREDENTIALS = [
    {"name": "Medical registration", "issuer": "National Medical Commission",
     "reference": "NMC Reg. [REGISTRATION NUMBER]", "status": "verified", "checked_on": "2026-09-14"},
    {"name": "MD Psychiatry", "issuer": "[UNIVERSITY]", "reference": "Degree certificate", "status": "verified",
     "checked_on": "2026-09-14"},
    {"name": "State medical council", "issuer": "Karnataka Medical Council", "reference": "KMC [REGISTRATION NUMBER]",
     "status": "verified", "checked_on": "2026-09-15"},
    {"name": "Professional indemnity insurance", "issuer": "[INSURER]", "reference": "Policy [POLICY NUMBER]",
     "status": "expiring", "expires_on": "2026-12-31"},
    {"name": "Telemedicine practice training", "issuer": "[TRAINING PROVIDER]",
     "reference": "Certificate uploaded 2 Dec", "status": "pending"},
]
PREFS = {"notify.results": True, "notify.messages": True, "notify.consent": True, "notify.reminders": True,
         "notify.digest": False, "notify.email": True}

# Dr. Rao's clients besides Maya: key, full name, age, city, languages, since, reason, sharing
CLIENTS = [
    ("arjun", "Arjun Mehta", 34, "Bengaluru", ["Hindi", "English"], t(10, 14),
     "Work pressure is constant. My chest feels tight on Sunday evenings.",
     ("active", ["screening_results", "ai_summary", "trends"], t(1, 14), None)),
    ("priya", "Priya Sharma", 41, "Bengaluru", ["English", "Hindi"], t(9, 2),
     "Low for months since my father passed. Finding it hard to enjoy anything.",
     ("active", ["screening_results", "trends"], t(12, 9), None)),
    ("rohan", "Rohan Desai", 27, "Bengaluru", ["English", "Gujarati"], t(10, 3),
     "Panicky in crowded places. Started avoiding the metro.",
     ("paused", ["screening_results", "trends"], None, t(12, 2, 8, 40))),
    ("kavya", "Kavya Reddy", 23, "Bengaluru", ["Telugu", "English"], t(12, 4),
     "First year of work, away from home. Feeling lonely and tired all the time.", None),
    ("imran", "Imran Qureshi", 38, "Bengaluru", ["Urdu", "Hindi", "English"], t(8, 19),
     "Waking at 3 am most nights. Night shifts used to be fine.",
     ("active", ["screening_results", "trends", "ai_summary"], t(2, 19), None)),
    ("neha", "Neha Joshi", 31, "Bengaluru", ["Marathi", "English"], t(10, 21),
     "Returning to work after maternity leave. Worried all the time.",
     ("active", ["screening_results", "check_ins", "ai_summary"], t(1, 21), None)),
    ("siddharth", "Siddharth Menon", 45, "Bengaluru", ["Malayalam", "English"], t(7, 11),
     "Mood has been flat since the restructuring at work.",
     ("active", ["screening_results", "trends"], t(1, 11), None)),
    ("fatima", "Fatima Shaikh", 36, "Bengaluru", ["Hindi", "English"], t(12, 1),
     "Caring for my mother and the children. No time to breathe.",
     ("active", ["screening_results"], t(2, 27), None)),
]

MINUTES = {"initial": 60, "follow_up": 50, "review": 20, "brief": 30}

# code, client key, start, type, mode, status, client note
ANANYA_APPTS = [
    ("apt-p-201", "imran", t(11, 30, 10), "review", "in_person", "completed", None),
    ("apt-p-202", "siddharth", t(11, 30, 11), "follow_up", "video", "completed", None),
    ("apt-p-203", "priya", t(11, 30, 17), "follow_up", "audio", "completed", None),
    ("apt-p-204", "fatima", t(12, 1, 9, 30), "initial", "audio", "completed", None),
    ("apt-p-205", "rohan", t(12, 1, 16), "follow_up", "video", "cancelled", None),
    ("apt-p-206", "arjun", t(12, 2, 11), "brief", "video", "no_show", None),
    ("apt-p-207", "neha", t(12, 2, 18), "follow_up", "video", "completed", None),
    ("apt-p-208", "imran", t(12, 4, 15), "follow_up", "in_person", "completed", None),
    ("apt-p-209", "neha", t(12, 6, 18, 30), "brief", "video", "completed", None),
    ("apt-p-210", "arjun", t(12, 6, 19, 45), "follow_up", "video", "upcoming",
     "Sunday evenings are the worst. Want to talk about the breathing exercise."),
    ("apt-p-211", "kavya", t(12, 6, 20, 45), "initial", "video", "upcoming",
     "Not sure where to start. Mostly tired and lonely."),
    ("apt-p-212", "siddharth", t(12, 7, 10), "follow_up", "video", "upcoming", None),
    ("apt-p-213", "fatima", t(12, 7, 12), "brief", "audio", "upcoming", None),
    ("apt-p-214", "priya", t(12, 7, 17, 30), "review", "audio", "upcoming", None),
    ("apt-p-215", "imran", t(12, 8, 9, 30), "review", "in_person", "upcoming", None),
    ("apt-p-216", "neha", t(12, 8, 18), "follow_up", "video", "upcoming", None),
    ("apt-p-217", "arjun", t(12, 9, 11), "brief", "video", "upcoming", None),
    ("apt-0990", "maya", t(11, 26, 18, 30), "follow_up", "video", "completed", None),
    ("apt-1042", "maya", t(12, 10, 18, 30), "follow_up", "video", "upcoming",
     "How to keep the wind-down going when work runs late."),
    ("apt-p-219", "kavya", t(12, 11, 16), "follow_up", "video", "upcoming", None),
    ("apt-p-220", "rohan", t(12, 12, 10), "follow_up", "video", "upcoming", None),
]

THREADS = {
    "arjun": [
        (True, "Hi Arjun, we missed you on Wednesday. Would you like to keep tonight’s slot at 7:45?", t(12, 3, 10, 5), True),
        (False, "Sorry about Wednesday, a deadline ran over. Yes, tonight works.", t(12, 3, 12, 40), True),
        (False, "I shared my stress check from Friday. It felt worse this week.", t(12, 6, 18, 52), False),
    ],
    "priya": [
        (True, "Your sharing for our sessions ends on 9 Dec. You can renew it in Settings if you would like me to "
               "keep seeing your trends.", t(12, 5, 11), True),
        (False, "Thank you, I will do that tonight. Is Monday still at 5:30?", t(12, 6, 17, 20), False),
    ],
    "maya": [
        (False, "The body scan has helped a lot this week. One bad night after a late meeting.", t(12, 6, 9, 20), True),
        (True, "That is good to hear, Maya. Let’s look at late-meeting nights on Thursday.", t(12, 6, 10, 2), True),
    ],
    "imran": [
        (True, "Please bring your sleep diary on Tuesday.", t(12, 4, 16, 10), True),
        (False, "Will do. See you then.", t(12, 4, 18, 30), True),
    ],
    "kavya": [
        (True, "Hello Kavya, I’m looking forward to meeting you this evening. You can choose what to share with me "
               "before we start, or not at all.", t(12, 5, 9), True),
    ],
    "neha": [
        (False, "Thank you for today. The grounding tip is useful.", t(12, 6, 19, 25), True),
    ],
}

# client key -> plan
PLANS = {
    "maya": dict(
        title="Settling sleep and evenings", updated=t(11, 26, 19, 40), review_on=dd(12, 21), shared=True,
        focus=["Sleep", "Evening worry"],
        summary="For the next four weeks we are focusing on steadier sleep and evenings that feel less rushed. We will "
                "look at how the wind-down routine is going at your next consultation and decide the next steps together.",
        between=["If sleep gets much worse, or you feel unsafe, contact me through Mettafy or use Help now.",
                 "Keep taking anything already prescribed as agreed. Do not change it without talking to me first."],
        review_label="Follow-up consultation · week of 21 Dec",
        goals=[("Wind down within 30 minutes", "On 5 of 7 nights, self-reported", .6),
               ("Keep a regular wake time", "Within 30 minutes, weekdays", .8)],
        tasks=[("Evening wind-down routine", "client", "Daily", True, True, "/explore/routine"),
               ("Repeat mood check", "client", "Due 20 Dec", False, True, "/assess"),
               ("Review shared trends before session", "clinician", "Due 10 Dec", False, False, None),
               ("Follow-up consultation", "clinician", "Book for week of 21 Dec", False, True, None)],
    ),
    "arjun": dict(
        title="Managing work stress", updated=t(11, 18), review_on=dd(12, 9), shared=True, focus=["Stress"],
        summary="", between=[], review_label="",
        goals=[("Two breathing breaks on workdays", "Logged in Mettafy", .3),
               ("Protect Sunday evenings", "No work email after 6 pm", .2)],
        tasks=[("Breathing reset, midday", "client", "Workdays", False, True, None),
               ("Rebook missed session from 2 Dec", "clinician", "Overdue", False, False, None),
               ("Repeat stress check", "client", "Due 18 Dec", False, True, None)],
    ),
    "imran": dict(
        title="Restoring sleep after shift work", updated=t(12, 4, 16), review_on=dd(12, 8), shared=True,
        focus=["Sleep"], summary="", between=[], review_label="",
        goals=[("Sleep 6.5 hours on work nights", "Sleep diary, weekly average", .7)],
        tasks=[("Sleep diary", "client", "Daily", True, True, None),
               ("Medication review", "clinician", "8 Dec", False, True, None)],
    ),
    "priya": dict(
        title="Grief and re-engagement", updated=t(11, 30, 18), review_on=dd(12, 7), shared=True,
        focus=["Mood"], summary="", between=[], review_label="",
        goals=[("One enjoyable activity a day", "Self-reported, weekly", .4)],
        tasks=[("15-minute walk", "client", "Daily", True, True, None),
               ("Ask Priya to renew sharing", "clinician", "Before 9 Dec", False, False, None)],
    ),
    "neha": dict(
        title="Returning to work with less worry", updated=t(12, 2, 19), review_on=None, shared=False,
        focus=["Worry"], summary="", between=[], review_label="",
        goals=[("Use grounding when worry spikes", "4 or more days a week", .5)],
        tasks=[("Grounding through your senses", "client", "When needed", False, True, None)],
    ),
}


async def seed(db: AsyncSession, ctx: dict) -> None:
    pw = hash_password(settings.seed_password)
    pros: dict[str, User] = {}
    for spec in PROS:
        if spec["key"] in ctx:
            u = ctx[spec["key"]]
        else:
            u = User(email=f"{spec['key']}@mettafy.test", password_hash=pw, role=Role.professional,
                     first_name=spec["first"], full_name=spec["name"], onboarded=True,
                     totp_secret=settings.seed_totp_secret, mfa_enabled=True, profile={})
            db.add(u)
            ctx[spec["key"]] = u
        pros[spec["key"]] = u
    await db.flush()

    for spec in PROS:
        u = pros[spec["key"]]
        ananya = spec["key"] == "ananya"
        db.add(ProfessionalProfile(
            user_id=u.id, slug=spec["slug"], kind=spec["kind"], credentials=spec["credentials"],
            registration=spec["registration"], verified=True, verified_on=spec["verified_on"],
            languages=spec["languages"], modes=spec["modes"], fees={m: spec["fee"] for m in spec["modes"]},
            fee_inr=spec["fee"], bio=spec["bio"], city=spec["city"], gender=spec["gender"], focus=spec["focus"],
            experience_years=spec["exp"], session_minutes=50, buffer_minutes=10, notice_hours=spec["notice"],
            window_weeks=6, rating=spec["rating"], reviews=spec["reviews"],
            offerings=OFFERINGS if ananya else [], credential_docs=CREDENTIALS if ananya else [],
            prefs=dict(PREFS),
        ))
        if ananya:
            for wd, ranges in ANANYA_WEEK.items():
                for a, b in ranges:
                    db.add(AvailabilityRule(professional_id=u.id, weekday=wd, start_min=a, end_min=b))
            for day, a, b, reason in ANANYA_OFF:
                db.add(AvailabilityException(professional_id=u.id, day=day, start_min=a, end_min=b, reason=reason))
        else:
            for wd, times in spec["week"].items():
                for h, m in times:
                    db.add(AvailabilityRule(professional_id=u.id, weekday=wd, start_min=hm(h, m),
                                            end_min=hm(h, m) + 50))

    # Clients
    maya = ctx["maya"]
    maya.profile = {**(maya.profile or {}), "age": 29, "city": "Bengaluru", "languages": ["English"]}
    clients: dict[str, User] = {"maya": maya}
    for key, full, age, city, langs, *_ in CLIENTS:
        u = User(email=f"{key}@mettafy.test", password_hash=pw, role=Role.consumer, first_name=full.split()[0],
                 full_name=full, onboarded=True,
                 profile={"age": age, "city": city, "languages": langs, "language": "en"})
        db.add(u)
        clients[key] = u
        ctx[key] = u
    await db.flush()

    ananya = pros["ananya"]
    # Consent to clinical sharing for everyone who shares (seed only).
    sharing = {"maya": ("active", ["screening_results", "trends", "check_ins", "ai_summary"], t(1, 10), None)}
    since = {"maya": t(11, 8)}
    reasons = {"maya": "I can’t switch off at night. I keep replaying the working day and it takes me ages to "
                       "fall asleep."}
    for key, _full, _a, _c, _l, s, reason, share in CLIENTS:
        since[key], reasons[key] = s, reason
        if share:
            sharing[key] = share
    for key in sharing:
        db.add(ConsentRecord(user_id=clients[key].id, purpose=Purpose.clinical_sharing, granted=True,
                             source="booking", created_at=since[key], updated_at=since[key]))

    rels: dict[str, Relationship] = {}
    for key in clients:
        r = Relationship(professional_id=ananya.id, client_id=clients[key].id, reason=reasons[key],
                         created_at=since[key], updated_at=since[key])
        db.add(r)
        rels[key] = r

    appts: dict[str, Appointment] = {}
    for code, key, start, typ, mode, status, note in ANANYA_APPTS:
        a = Appointment(code=code, client_id=clients[key].id, professional_id=ananya.id, start=start,
                        minutes=MINUTES[typ], mode=mode, session_type=typ,
                        fee_inr={"initial": 2000, "follow_up": 1500, "review": 800, "brief": 1000}[typ],
                        status=status, payment_state="refunded" if status == "cancelled" else "paid",
                        note=note or "", created_at=min(start, since[key]) if key != "maya" else t(11, 26))
        db.add(a)
        appts[code] = a
    # Maya's other appointments.
    rahul, sara = pros["rahul"], pros["sara"]
    db.add(Appointment(code="apt-0988", client_id=maya.id, professional_id=rahul.id, start=t(11, 26, 11),
                       minutes=30, mode="audio", session_type="initial", fee_inr=1200, status="completed",
                       payment_state="paid"))
    db.add(Appointment(code="apt-0931", client_id=maya.id, professional_id=sara.id, start=t(11, 12, 20),
                       minutes=30, mode="chat", session_type="initial", fee_inr=800, status="cancelled",
                       payment_state="refunded", cancelled_at=t(11, 10, 9), cancelled_by="client"))
    db.add(Relationship(professional_id=rahul.id, client_id=maya.id, created_at=t(11, 20), updated_at=t(11, 20)))
    db.add(Relationship(professional_id=sara.id, client_id=maya.id, created_at=t(11, 5), updated_at=t(11, 5)))
    await db.flush()

    # One grant per sharing client, on their next (or latest) appointment with Dr. Rao.
    for key, (status, cats, expires, changed) in sharing.items():
        mine = [a for a in appts.values() if a.client_id == clients[key].id and a.status != "cancelled"]
        a = max(mine, key=lambda a: a.start)
        db.add(SharingGrant(appointment_id=a.id, client_id=clients[key].id, professional_id=ananya.id,
                            categories=cats, status=status, expires_at=expires, changed_at=changed,
                            created_at=since[key], updated_at=changed or since[key]))

    for key, msgs in THREADS.items():
        for from_pro, body, at, read in msgs:
            db.add(Message(relationship_id=rels[key].id, sender_id=ananya.id if from_pro else clients[key].id,
                           from_professional=from_pro, body=body, read_at=at if read else None,
                           created_at=at, updated_at=at))

    for key, p in PLANS.items():
        plan = CarePlan(client_id=clients[key].id, professional_id=ananya.id, title=p["title"], summary=p["summary"],
                        focus=p["focus"], between_sessions=p["between"], shared=p["shared"],
                        review_on=p["review_on"], review_label=p["review_label"],
                        created_at=p["updated"], updated_at=p["updated"])
        db.add(plan)
        await db.flush()
        for i, (title, measure, progress) in enumerate(p["goals"]):
            db.add(CarePlanGoal(plan_id=plan.id, title=title, measure=measure, progress=progress, position=i))
        for i, (title, owner, due, done, visible, route) in enumerate(p["tasks"]):
            db.add(CarePlanTask(plan_id=plan.id, title=title, owner=owner, due_label=due, done=done,
                                visible_to_client=visible, route=route, position=i))
    await db.flush()
