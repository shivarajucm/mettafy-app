"""Assessments: recheck reminder and safety follow-up, each sent once per
result.

Revision ID: 0005_assessment_reminders
Revises: 0004_assessment_reporting
Create Date: 2026-12-08 15:00:00
"""

from alembic import op
import sqlalchemy as sa


revision = '0005_assessment_reminders'
down_revision = '0004_assessment_reporting'
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.add_column('assessment_results', sa.Column('recheck_reminded_at', sa.DateTime(timezone=True), nullable=True))
    op.add_column('assessment_results', sa.Column('safety_followup_at', sa.DateTime(timezone=True), nullable=True))


def downgrade() -> None:
    op.drop_column('assessment_results', 'safety_followup_at')
    op.drop_column('assessment_results', 'recheck_reminded_at')
