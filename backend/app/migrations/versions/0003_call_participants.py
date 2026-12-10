"""Calls: one row per person per consultation call (Cloudflare Realtime).

Revision ID: 0003_call_participants
Revises: 0002_cover_url
Create Date: 2026-12-07 12:00:00
"""

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql


revision = '0003_call_participants'
down_revision = '0002_cover_url'
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        'call_participants',
        sa.Column('appointment_id', sa.UUID(), nullable=False),
        sa.Column('user_id', sa.UUID(), nullable=False),
        sa.Column('role', sa.String(length=12), nullable=False),
        sa.Column('cf_session_id', sa.String(length=64), nullable=True),
        sa.Column('tracks', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
        sa.Column('chat', sa.Boolean(), nullable=False),
        sa.Column('version', sa.Integer(), nullable=False),
        sa.Column('state', sa.String(length=12), nullable=False),
        sa.Column('joined_at', sa.DateTime(timezone=True), nullable=True),
        sa.Column('left_at', sa.DateTime(timezone=True), nullable=True),
        sa.Column('id', sa.UUID(), nullable=False),
        sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
        sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
        sa.ForeignKeyConstraint(['appointment_id'], ['care_appointments.id'], ondelete='CASCADE'),
        sa.ForeignKeyConstraint(['user_id'], ['users.id'], ondelete='CASCADE'),
        sa.PrimaryKeyConstraint('id'),
        sa.UniqueConstraint('appointment_id', 'user_id'),
    )
    op.create_index(op.f('ix_call_participants_appointment_id'), 'call_participants', ['appointment_id'], unique=False)
    op.create_index(op.f('ix_call_participants_user_id'), 'call_participants', ['user_id'], unique=False)


def downgrade() -> None:
    op.drop_index(op.f('ix_call_participants_user_id'), table_name='call_participants')
    op.drop_index(op.f('ix_call_participants_appointment_id'), table_name='call_participants')
    op.drop_table('call_participants')
