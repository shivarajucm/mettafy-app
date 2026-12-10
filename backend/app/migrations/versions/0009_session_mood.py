"""Wellness: optional mood before and after a practice (1 rough … 5 great),
both chosen by the person and both skippable.

Revision ID: 0009_session_mood
Revises: 0008_assessment_wording
Create Date: 2026-12-10 20:00:00
"""

from alembic import op
import sqlalchemy as sa


revision = '0009_session_mood'
down_revision = '0008_assessment_wording'
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.add_column('wellness_sessions', sa.Column('mood_before', sa.SmallInteger(), nullable=True))
    op.add_column('wellness_sessions', sa.Column('mood_after', sa.SmallInteger(), nullable=True))
    op.create_check_constraint('ck_wellness_sessions_mood_before', 'wellness_sessions',
                               'mood_before BETWEEN 1 AND 5')
    op.create_check_constraint('ck_wellness_sessions_mood_after', 'wellness_sessions',
                               'mood_after BETWEEN 1 AND 5')


def downgrade() -> None:
    op.drop_constraint('ck_wellness_sessions_mood_after', 'wellness_sessions', type_='check')
    op.drop_constraint('ck_wellness_sessions_mood_before', 'wellness_sessions', type_='check')
    op.drop_column('wellness_sessions', 'mood_after')
    op.drop_column('wellness_sessions', 'mood_before')
