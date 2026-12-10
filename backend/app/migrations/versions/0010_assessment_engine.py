"""Multimodal assessment engine (docs/ASSESSMENT_ENGINE.md): pathways
(versioned blueprints), clinical reviewers, runs and their tasks, adaptive
decisions, recordings (files live in object storage), background jobs,
integrated reports and the media library (assets, versions, collections,
usage).

Revision ID: 0010_assessment_engine
Revises: 0009_session_mood
Create Date: 2026-12-10 14:31:50.900679
"""

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql

revision = '0010_assessment_engine'
down_revision = '0009_session_mood'
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table('assessment_jobs',
    sa.Column('kind', sa.String(length=30), nullable=False),
    sa.Column('ref_id', sa.UUID(), nullable=False),
    sa.Column('status', sa.String(length=20), nullable=False),
    sa.Column('attempts', sa.Integer(), nullable=False),
    sa.Column('max_attempts', sa.Integer(), nullable=False),
    sa.Column('run_after', sa.DateTime(timezone=True), nullable=False),
    sa.Column('locked_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('finished_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('last_error', sa.String(length=300), nullable=True),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.PrimaryKeyConstraint('id')
    )
    op.create_index('ix_assessment_jobs_due', 'assessment_jobs', ['status', 'run_after'], unique=False)
    op.create_index(op.f('ix_assessment_jobs_ref_id'), 'assessment_jobs', ['ref_id'], unique=False)
    op.create_table('assessment_media_assets',
    sa.Column('key', sa.String(length=80), nullable=False),
    sa.Column('name', sa.String(length=200), nullable=False),
    sa.Column('category', sa.String(length=30), nullable=False),
    sa.Column('media_type', sa.String(length=10), nullable=False),
    sa.Column('language', sa.String(length=10), nullable=True),
    sa.Column('source_kind', sa.String(length=20), nullable=False),
    sa.Column('source_name', sa.String(length=200), nullable=False),
    sa.Column('source_url', sa.String(length=500), nullable=False),
    sa.Column('licence_type', sa.String(length=120), nullable=False),
    sa.Column('commercial_use', sa.Boolean(), nullable=False),
    sa.Column('redistribution', sa.Boolean(), nullable=False),
    sa.Column('derivatives', sa.Boolean(), nullable=False),
    sa.Column('attribution', sa.Text(), nullable=False),
    sa.Column('consent_reference', sa.String(length=200), nullable=False),
    sa.Column('restrictions', sa.Text(), nullable=False),
    sa.Column('licence_cleared_by', sa.String(length=200), nullable=True),
    sa.Column('licence_cleared_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('status', sa.String(length=20), nullable=False),
    sa.Column('approved_by', sa.UUID(), nullable=True),
    sa.Column('approved_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('meta', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['approved_by'], ['users.id'], ondelete='SET NULL'),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('key')
    )
    op.create_table('assessment_media_collections',
    sa.Column('key', sa.String(length=80), nullable=False),
    sa.Column('version', sa.Integer(), nullable=False),
    sa.Column('name', sa.String(length=200), nullable=False),
    sa.Column('purpose', sa.String(length=60), nullable=False),
    sa.Column('status', sa.String(length=20), nullable=False),
    sa.Column('items', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('published_by', sa.UUID(), nullable=True),
    sa.Column('published_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['published_by'], ['users.id'], ondelete='SET NULL'),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('key', 'version', name='uq_assessment_media_collection')
    )
    op.create_index(op.f('ix_assessment_media_collections_key'), 'assessment_media_collections', ['key'], unique=False)
    op.create_index('uq_assessment_media_collection_published', 'assessment_media_collections', ['key'], unique=True, postgresql_where=sa.text("status = 'published'"))
    op.create_table('assessment_pathways',
    sa.Column('pathway_id', sa.String(length=60), nullable=False),
    sa.Column('version', sa.String(length=20), nullable=False),
    sa.Column('status', sa.String(length=20), nullable=False),
    sa.Column('blueprint', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('checksum', sa.String(length=64), nullable=False),
    sa.Column('origin', sa.String(length=20), nullable=False),
    sa.Column('clinical_approved_by', sa.String(length=200), nullable=True),
    sa.Column('clinical_approved_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('clinical_notes', sa.Text(), nullable=False),
    sa.Column('published_by', sa.UUID(), nullable=True),
    sa.Column('published_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('retired_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['published_by'], ['users.id'], ondelete='SET NULL'),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('pathway_id', 'version', name='uq_assessment_pathway_version')
    )
    op.create_index(op.f('ix_assessment_pathways_pathway_id'), 'assessment_pathways', ['pathway_id'], unique=False)
    op.create_index('uq_assessment_pathway_published', 'assessment_pathways', ['pathway_id'], unique=True, postgresql_where=sa.text("status = 'published'"))
    op.create_table('assessment_reviewers',
    sa.Column('user_id', sa.UUID(), nullable=False),
    sa.Column('display_name', sa.String(length=200), nullable=False),
    sa.Column('qualification', sa.String(length=200), nullable=False),
    sa.Column('active', sa.Boolean(), nullable=False),
    sa.Column('granted_by', sa.UUID(), nullable=True),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['granted_by'], ['users.id'], ondelete='SET NULL'),
    sa.ForeignKeyConstraint(['user_id'], ['users.id'], ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('user_id')
    )
    op.create_table('assessment_media_versions',
    sa.Column('asset_id', sa.UUID(), nullable=False),
    sa.Column('version', sa.Integer(), nullable=False),
    sa.Column('content_type', sa.String(length=60), nullable=False),
    sa.Column('provider', sa.String(length=20), nullable=False),
    sa.Column('storage_key', sa.String(length=260), nullable=False),
    sa.Column('resource_type', sa.String(length=10), nullable=False),
    sa.Column('fmt', sa.String(length=10), nullable=False),
    sa.Column('size_bytes', sa.BigInteger(), nullable=False),
    sa.Column('sha256', sa.String(length=64), nullable=False),
    sa.Column('notes', sa.Text(), nullable=False),
    sa.Column('created_by', sa.UUID(), nullable=True),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['asset_id'], ['assessment_media_assets.id'], ondelete='RESTRICT'),
    sa.ForeignKeyConstraint(['created_by'], ['users.id'], ondelete='SET NULL'),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('asset_id', 'version', name='uq_assessment_media_version')
    )
    op.create_index(op.f('ix_assessment_media_versions_asset_id'), 'assessment_media_versions', ['asset_id'], unique=False)
    op.create_table('assessment_runs',
    sa.Column('user_id', sa.UUID(), nullable=False),
    sa.Column('pathway_id', sa.String(length=60), nullable=False),
    sa.Column('pathway_version', sa.String(length=20), nullable=False),
    sa.Column('pathway_row_id', sa.UUID(), nullable=False),
    sa.Column('mode', sa.String(length=20), nullable=False),
    sa.Column('state', sa.String(length=30), nullable=False),
    sa.Column('rules_version', sa.String(length=20), nullable=False),
    sa.Column('current_task', sa.String(length=60), nullable=True),
    sa.Column('language', sa.String(length=10), nullable=False),
    sa.Column('consents', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('modalities', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('device', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('safety_flag', sa.Boolean(), nullable=False),
    sa.Column('review_required', sa.Boolean(), nullable=False),
    sa.Column('assigned_by', sa.UUID(), nullable=True),
    sa.Column('task_filter', postgresql.JSONB(astext_type=sa.Text()), nullable=True),
    sa.Column('reviewed_by', sa.UUID(), nullable=True),
    sa.Column('reviewed_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('entitlement', sa.String(length=20), nullable=False),
    sa.Column('started_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('paused_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('completed_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('last_activity_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['assigned_by'], ['users.id'], ondelete='SET NULL'),
    sa.ForeignKeyConstraint(['pathway_row_id'], ['assessment_pathways.id'], ondelete='RESTRICT'),
    sa.ForeignKeyConstraint(['reviewed_by'], ['users.id'], ondelete='SET NULL'),
    sa.ForeignKeyConstraint(['user_id'], ['users.id'], ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id')
    )
    op.create_index(op.f('ix_assessment_runs_pathway_id'), 'assessment_runs', ['pathway_id'], unique=False)
    op.create_index(op.f('ix_assessment_runs_state'), 'assessment_runs', ['state'], unique=False)
    op.create_index(op.f('ix_assessment_runs_user_id'), 'assessment_runs', ['user_id'], unique=False)
    op.create_table('assessment_decisions',
    sa.Column('run_id', sa.UUID(), nullable=False),
    sa.Column('rule_id', sa.String(length=60), nullable=False),
    sa.Column('rules_version', sa.String(length=20), nullable=False),
    sa.Column('task_key', sa.String(length=60), nullable=True),
    sa.Column('action', sa.String(length=30), nullable=False),
    sa.Column('inputs', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['run_id'], ['assessment_runs.id'], ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id')
    )
    op.create_index(op.f('ix_assessment_decisions_run_id'), 'assessment_decisions', ['run_id'], unique=False)
    op.create_table('assessment_reports',
    sa.Column('run_id', sa.UUID(), nullable=False),
    sa.Column('user_id', sa.UUID(), nullable=False),
    sa.Column('report_version', sa.String(length=20), nullable=False),
    sa.Column('body', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('narrative', postgresql.JSONB(astext_type=sa.Text()), nullable=True),
    sa.Column('narrative_model', sa.String(length=60), nullable=True),
    sa.Column('requires_review', sa.Boolean(), nullable=False),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['run_id'], ['assessment_runs.id'], ondelete='CASCADE'),
    sa.ForeignKeyConstraint(['user_id'], ['users.id'], ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('run_id')
    )
    op.create_index(op.f('ix_assessment_reports_user_id'), 'assessment_reports', ['user_id'], unique=False)
    op.create_table('assessment_run_tasks',
    sa.Column('run_id', sa.UUID(), nullable=False),
    sa.Column('task_key', sa.String(length=60), nullable=False),
    sa.Column('kind', sa.String(length=40), nullable=False),
    sa.Column('modality', sa.String(length=20), nullable=False),
    sa.Column('layer', sa.String(length=20), nullable=False),
    sa.Column('stage', sa.String(length=60), nullable=False),
    sa.Column('position', sa.Integer(), nullable=False),
    sa.Column('required', sa.Boolean(), nullable=False),
    sa.Column('status', sa.String(length=20), nullable=False),
    sa.Column('reason', sa.String(length=60), nullable=True),
    sa.Column('attempts', sa.Integer(), nullable=False),
    sa.Column('instrument_id', sa.String(length=40), nullable=True),
    sa.Column('assessment_session_id', sa.UUID(), nullable=True),
    sa.Column('result_id', sa.UUID(), nullable=True),
    sa.Column('stimulus', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('events', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('metrics', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('quality', postgresql.JSONB(astext_type=sa.Text()), nullable=False),
    sa.Column('scoring_version', sa.String(length=20), nullable=True),
    sa.Column('started_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('completed_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['result_id'], ['assessment_results.id'], ondelete='SET NULL'),
    sa.ForeignKeyConstraint(['run_id'], ['assessment_runs.id'], ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('run_id', 'task_key', name='uq_assessment_run_task')
    )
    op.create_index(op.f('ix_assessment_run_tasks_run_id'), 'assessment_run_tasks', ['run_id'], unique=False)
    op.create_table('assessment_media_usage',
    sa.Column('task_id', sa.UUID(), nullable=False),
    sa.Column('version_id', sa.UUID(), nullable=False),
    sa.Column('collection_key', sa.String(length=80), nullable=False),
    sa.Column('collection_version', sa.Integer(), nullable=False),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['task_id'], ['assessment_run_tasks.id'], ondelete='CASCADE'),
    sa.ForeignKeyConstraint(['version_id'], ['assessment_media_versions.id'], ondelete='RESTRICT'),
    sa.PrimaryKeyConstraint('id')
    )
    op.create_index(op.f('ix_assessment_media_usage_task_id'), 'assessment_media_usage', ['task_id'], unique=False)
    op.create_index(op.f('ix_assessment_media_usage_version_id'), 'assessment_media_usage', ['version_id'], unique=False)
    op.create_table('assessment_recordings',
    sa.Column('user_id', sa.UUID(), nullable=False),
    sa.Column('run_id', sa.UUID(), nullable=False),
    sa.Column('task_id', sa.UUID(), nullable=False),
    sa.Column('kind', sa.String(length=10), nullable=False),
    sa.Column('content_type', sa.String(length=60), nullable=False),
    sa.Column('provider', sa.String(length=20), nullable=True),
    sa.Column('storage_key', sa.String(length=260), nullable=True),
    sa.Column('resource_type', sa.String(length=10), nullable=False),
    sa.Column('fmt', sa.String(length=10), nullable=False),
    sa.Column('size_bytes', sa.BigInteger(), nullable=False),
    sa.Column('sha256', sa.String(length=64), nullable=False),
    sa.Column('seconds', sa.Float(), nullable=True),
    sa.Column('status', sa.String(length=20), nullable=False),
    sa.Column('keep', sa.Boolean(), nullable=False),
    sa.Column('keep_until', sa.DateTime(timezone=True), nullable=True),
    sa.Column('deleted_at', sa.DateTime(timezone=True), nullable=True),
    sa.Column('delete_reason', sa.String(length=30), nullable=True),
    sa.Column('transcript', sa.Text(), nullable=True),
    sa.Column('id', sa.UUID(), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), nullable=False),
    sa.Column('updated_at', sa.DateTime(timezone=True), nullable=False),
    sa.ForeignKeyConstraint(['run_id'], ['assessment_runs.id'], ondelete='CASCADE'),
    sa.ForeignKeyConstraint(['task_id'], ['assessment_run_tasks.id'], ondelete='CASCADE'),
    sa.ForeignKeyConstraint(['user_id'], ['users.id'], ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id')
    )
    op.create_index(op.f('ix_assessment_recordings_run_id'), 'assessment_recordings', ['run_id'], unique=False)
    op.create_index(op.f('ix_assessment_recordings_user_id'), 'assessment_recordings', ['user_id'], unique=False)


def downgrade() -> None:
    op.drop_index(op.f('ix_assessment_recordings_user_id'), table_name='assessment_recordings')
    op.drop_index(op.f('ix_assessment_recordings_run_id'), table_name='assessment_recordings')
    op.drop_table('assessment_recordings')
    op.drop_index(op.f('ix_assessment_media_usage_version_id'), table_name='assessment_media_usage')
    op.drop_index(op.f('ix_assessment_media_usage_task_id'), table_name='assessment_media_usage')
    op.drop_table('assessment_media_usage')
    op.drop_index(op.f('ix_assessment_run_tasks_run_id'), table_name='assessment_run_tasks')
    op.drop_table('assessment_run_tasks')
    op.drop_index(op.f('ix_assessment_reports_user_id'), table_name='assessment_reports')
    op.drop_table('assessment_reports')
    op.drop_index(op.f('ix_assessment_decisions_run_id'), table_name='assessment_decisions')
    op.drop_table('assessment_decisions')
    op.drop_index(op.f('ix_assessment_runs_user_id'), table_name='assessment_runs')
    op.drop_index(op.f('ix_assessment_runs_state'), table_name='assessment_runs')
    op.drop_index(op.f('ix_assessment_runs_pathway_id'), table_name='assessment_runs')
    op.drop_table('assessment_runs')
    op.drop_index(op.f('ix_assessment_media_versions_asset_id'), table_name='assessment_media_versions')
    op.drop_table('assessment_media_versions')
    op.drop_table('assessment_reviewers')
    op.drop_index('uq_assessment_pathway_published', table_name='assessment_pathways', postgresql_where=sa.text("status = 'published'"))
    op.drop_index(op.f('ix_assessment_pathways_pathway_id'), table_name='assessment_pathways')
    op.drop_table('assessment_pathways')
    op.drop_index('uq_assessment_media_collection_published', table_name='assessment_media_collections', postgresql_where=sa.text("status = 'published'"))
    op.drop_index(op.f('ix_assessment_media_collections_key'), table_name='assessment_media_collections')
    op.drop_table('assessment_media_collections')
    op.drop_table('assessment_media_assets')
    op.drop_index(op.f('ix_assessment_jobs_ref_id'), table_name='assessment_jobs')
    op.drop_index('ix_assessment_jobs_due', table_name='assessment_jobs')
    op.drop_table('assessment_jobs')
