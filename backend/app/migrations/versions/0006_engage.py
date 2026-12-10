"""Engagement: nudges sent, milestones, programme enrolments.

Revision ID: 0006_engage
Revises: 0005_assessment_reminders
Create Date: 2026-12-08 18:00:00
"""

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql


revision = '0006_engage'
down_revision = '0005_assessment_reminders'
branch_labels = None
depends_on = None


def _base() -> list:
    return [
        sa.Column('id', postgresql.UUID(as_uuid=True), primary_key=True),
        sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.func.now(), nullable=False),
        sa.Column('updated_at', sa.DateTime(timezone=True), server_default=sa.func.now(), nullable=False),
        sa.Column('user_id', postgresql.UUID(as_uuid=True), sa.ForeignKey('users.id', ondelete='CASCADE'),
                  nullable=False),
    ]


def upgrade() -> None:
    op.create_table('engage_nudges', *_base(), sa.Column('key', sa.String(40), nullable=False),
                    sa.Column('day', sa.Date(), nullable=False),
                    sa.UniqueConstraint('user_id', 'key', 'day', name='uq_engage_nudge_day'))
    op.create_index('ix_engage_nudges_user_id', 'engage_nudges', ['user_id'])
    op.create_index('ix_engage_nudges_day', 'engage_nudges', ['day'])
    op.create_table('engage_milestones', *_base(), sa.Column('key', sa.String(60), nullable=False),
                    sa.Column('reached_on', sa.Date(), nullable=False),
                    sa.Column('seen_at', sa.DateTime(timezone=True), nullable=True),
                    sa.UniqueConstraint('user_id', 'key', name='uq_engage_milestone'))
    op.create_index('ix_engage_milestones_user_id', 'engage_milestones', ['user_id'])
    op.create_table('engage_enrolments', *_base(), sa.Column('programme', sa.String(40), nullable=False),
                    sa.Column('version', sa.String(20), nullable=False),
                    sa.Column('started_on', sa.Date(), nullable=False),
                    sa.Column('status', sa.String(12), nullable=False, server_default='active'),
                    sa.Column('done', postgresql.JSONB(), nullable=False, server_default='[]'),
                    sa.Column('finished_on', sa.Date(), nullable=True))
    op.create_index('ix_engage_enrolments_user_id', 'engage_enrolments', ['user_id'])
    op.create_index('uq_engage_enrolment_active', 'engage_enrolments', ['user_id'], unique=True,
                    postgresql_where=sa.text("status = 'active'"))


def downgrade() -> None:
    op.drop_table('engage_enrolments')
    op.drop_table('engage_milestones')
    op.drop_table('engage_nudges')
