"""Assessments: reported score (average / percentage / count), screening
criteria, the wording language of a session, and the PC-PTSD-5 id rename
(pcl5 → pcptsd5).

Revision ID: 0004_assessment_reporting
Revises: 0003_call_participants
Create Date: 2026-12-08 12:00:00
"""

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql


revision = '0004_assessment_reporting'
down_revision = '0003_call_participants'
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.add_column('assessment_results',
                  sa.Column('reported', postgresql.JSONB(astext_type=sa.Text()), nullable=True))
    op.add_column('assessment_results',
                  sa.Column('criteria', postgresql.JSONB(astext_type=sa.Text()), nullable=False,
                            server_default=sa.text("'[]'::jsonb")))
    op.add_column('assessment_sessions',
                  sa.Column('language', sa.String(length=10), nullable=False, server_default='en'))
    for table in ('assessment_results', 'assessment_sessions'):
        op.execute(f"UPDATE {table} SET instrument_id = 'pcptsd5' WHERE instrument_id = 'pcl5'")


def downgrade() -> None:
    for table in ('assessment_results', 'assessment_sessions'):
        op.execute(f"UPDATE {table} SET instrument_id = 'pcl5' WHERE instrument_id = 'pcptsd5'")
    op.drop_column('assessment_sessions', 'language')
    op.drop_column('assessment_results', 'criteria')
    op.drop_column('assessment_results', 'reported')
