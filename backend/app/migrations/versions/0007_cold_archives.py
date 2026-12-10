"""Cold storage for deleted accounts (app/modules/archive).

Revision ID: 0007_cold_archives
Revises: 0006_engage
Create Date: 2026-12-10 12:00:00
"""

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql


revision = '0007_cold_archives'
down_revision = '0006_engage'
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        'cold_archives',
        sa.Column('id', postgresql.UUID(as_uuid=True), primary_key=True),
        sa.Column('user_id', postgresql.UUID(as_uuid=True), nullable=False, unique=True),
        sa.Column('email', sa.String(320), nullable=False),
        sa.Column('role', sa.String(20), nullable=False),
        sa.Column('password_hash', sa.String(255), nullable=False),
        sa.Column('reason', sa.String(40), nullable=False),
        sa.Column('requested_at', sa.DateTime(timezone=True), nullable=True),
        sa.Column('archived_at', sa.DateTime(timezone=True), nullable=False),
        sa.Column('row_count', sa.Integer(), nullable=False),
        sa.Column('format', sa.Integer(), nullable=False),
        sa.Column('payload', sa.LargeBinary(), nullable=False),
    )
    op.create_index('ix_cold_archives_email', 'cold_archives', ['email'])
    op.create_index('ix_cold_archives_archived_at', 'cold_archives', ['archived_at'])


def downgrade() -> None:
    op.drop_table('cold_archives')
