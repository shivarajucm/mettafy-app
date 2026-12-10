"""Approved questionnaire wording in the database (assessment_wording), with
the English originals of the public-domain checks: PHQ-9, GAD-7 and
PC-PTSD-5.

Only questionnaires whose rights holders place them in the public domain
are written here, because this file is in source control. Other approved
wording is imported with `python -m app.modules.assessment.wording_admin`.
Every row starts unverified: a named person compares it with the official
form and runs `wording_admin verify` before the release gate lets it through.

Revision ID: 0008_assessment_wording
Revises: 0007_cold_archives
Create Date: 2026-12-10 18:00:00
"""

import uuid
from datetime import datetime, timezone

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql


revision = '0008_assessment_wording'
down_revision = '0007_cold_archives'
branch_labels = None
depends_on = None


FREQ4 = ["Not at all", "Several days", "More than half the days", "Nearly every day"]
DIFFICULTY4 = ["Not difficult at all", "Somewhat difficult", "Very difficult", "Extremely difficult"]
PHQ_DAILY_LIFE = ("If you checked off any problems, how difficult have these problems made it for you to do "
                  "your work, take care of things at home, or get along with other people?")
PHQ_CREDIT = ("Developed by Drs. Robert L. Spitzer, Janet B.W. Williams, Kurt Kroenke and colleagues, with an "
              "educational grant from Pfizer Inc. No permission is required to reproduce, translate, display "
              "or distribute.")

PHQ9 = {
    "instrument_id": "phq9", "language": "en", "instrument_version": "2026.2",
    "source": ("PHQ-9, English original (Pfizer PHQ Screeners, phqscreeners.com). The nine items, answer "
               "labels and closing question were compared word for word with the official 'Instructions "
               "for Patient Health Questionnaire (PHQ) and GAD-7 Measures' on 2026-12-10. The stem is "
               "the standalone PHQ-9 form: https://www.phqscreeners.com/images/sites/g/files/g10060481/f/201412/"
               "PHQ-9_English.pdf"),
    "attribution": PHQ_CREDIT,
    "stem": "Over the last 2 weeks, how often have you been bothered by any of the following problems?",
    "items": [
        "Little interest or pleasure in doing things",
        "Feeling down, depressed, or hopeless",
        "Trouble falling or staying asleep, or sleeping too much",
        "Feeling tired or having little energy",
        "Poor appetite or overeating",
        "Feeling bad about yourself — or that you are a failure or have let yourself or your family down",
        "Trouble concentrating on things, such as reading the newspaper or watching television",
        ("Moving or speaking so slowly that other people could have noticed? Or the opposite — being so "
         "fidgety or restless that you have been moving around a lot more than usual"),
        "Thoughts that you would be better off dead or of hurting yourself in some way",
        PHQ_DAILY_LIFE,
    ],
    "scale": FREQ4,
    "item_options": {"9": DIFFICULTY4},
    "notes": "Transcribed by the engineering team from the official form and instruction manual.",
}

GAD7 = {
    "instrument_id": "gad7", "language": "en", "instrument_version": "2026.2",
    "source": ("GAD-7, English original: https://www.phqscreeners.com/images/sites/g/files/g10060481/f/"
               "201412/GAD-7_English.pdf (Pfizer PHQ Screeners), compared word for word on 2026-12-10. In "
               "the public domain according to the official instruction manual (page 8). The closing "
               "daily-life question is the PHQ's (from the official PHQ-9 form); the Pfizer GAD-7 form "
               "does not print it."),
    "attribution": PHQ_CREDIT,
    "stem": "Over the last 2 weeks, how often have you been bothered by the following problems?",
    "items": [
        "Feeling nervous, anxious or on edge",
        "Not being able to stop or control worrying",
        "Worrying too much about different things",
        "Trouble relaxing",
        "Being so restless that it is hard to sit still",
        "Becoming easily annoyed or irritable",
        "Feeling afraid as if something awful might happen",
        PHQ_DAILY_LIFE,
    ],
    "scale": FREQ4,
    "item_options": {"7": DIFFICULTY4},
    "notes": ("Transcribed by the engineering team. Clinical sign-off: confirm keeping the unscored PHQ "
              "daily-life question after the GAD-7 (it is not on the Pfizer GAD-7 form)."),
}

PCPTSD5 = {
    "instrument_id": "pcptsd5", "language": "en", "instrument_version": "2026.1",
    "source": ("PC-PTSD-5 (2022 form), U.S. Department of Veterans Affairs, National Center for PTSD: "
               "https://www.ptsd.va.gov/professional/assessment/screens/pc-ptsd.asp. Public domain and not "
               "copyrighted. Compared word for word with the official form on 2026-12-10."),
    "attribution": ("Prins, A., Bovin, M. J., Kimerling, R., Kaloupek, D. G., Marx, B. P., Pless Kaiser, A., & "
                    "Schnurr, P. P. (2015). The Primary Care PTSD Screen for DSM-5 (PC-PTSD-5). [Measurement "
                    "instrument]. Available from https://www.ptsd.va.gov"),
    "stem": "In the past month, have you...",
    "items": [
        ("Sometimes things happen to people that are unusually or especially frightening, horrible, or "
         "traumatic. For example:\n"
         "• a serious accident or fire\n"
         "• a physical or sexual assault or abuse\n"
         "• an earthquake or flood\n"
         "• a war\n"
         "• seeing someone be killed or seriously injured\n"
         "• having a loved one die through homicide or suicide.\n"
         "Have you ever experienced this kind of event?"),
        "had nightmares about the event(s) or thought about the event(s) when you did not want to?",
        ("tried hard not to think about the event(s) or went out of your way to avoid situations that "
         "reminded you of the event(s)?"),
        "been constantly on guard, watchful, or easily startled?",
        "felt numb or detached from people, activities, or your surroundings?",
        ("felt guilty or unable to stop blaming yourself or others for the event(s) or any problems the "
         "event(s) may have caused?"),
    ],
    "scale": ["No", "Yes"],
    "item_options": {},
    "notes": ("The official form says the measure is for use by qualified health professionals and "
              "researchers; in Mettafy it stays locked until a professional opens it. The VA notes a "
              "cut-point of 4 balanced false positives and negatives in VA primary care (lower may suit "
              "women); the registry uses 3, for clinical sign-off to confirm."),
}


def upgrade() -> None:
    table = op.create_table(
        'assessment_wording',
        sa.Column('id', postgresql.UUID(as_uuid=True), primary_key=True),
        sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
        sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
        sa.Column('instrument_id', sa.String(40), nullable=False),
        sa.Column('language', sa.String(10), nullable=False),
        sa.Column('instrument_version', sa.String(40), nullable=False),
        sa.Column('source', sa.Text(), nullable=False),
        sa.Column('attribution', sa.Text(), nullable=False),
        sa.Column('stem', sa.Text(), nullable=True),
        sa.Column('items', postgresql.JSONB(), nullable=False),
        sa.Column('scale', postgresql.JSONB(), nullable=True),
        sa.Column('item_options', postgresql.JSONB(), nullable=False),
        sa.Column('notes', sa.Text(), nullable=False),
        sa.Column('verified_by', sa.String(200), nullable=True),
        sa.Column('verified_at', sa.DateTime(timezone=True), nullable=True),
        sa.UniqueConstraint('instrument_id', 'language', 'instrument_version', name='uq_assessment_wording'),
    )
    op.create_index('ix_assessment_wording_instrument_id', 'assessment_wording', ['instrument_id'])
    now = datetime.now(timezone.utc)
    op.bulk_insert(table, [
        {"id": uuid.uuid4(), "created_at": now, "updated_at": now, "verified_by": None, "verified_at": None, **row}
        for row in (PHQ9, GAD7, PCPTSD5)
    ])


def downgrade() -> None:
    op.drop_table('assessment_wording')
