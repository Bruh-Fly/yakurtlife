"""Add server-enforced user roles, account status, and admin audit events."""
from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql

revision = "0004_admin_roles_and_audit"
down_revision = "0003_food_analysis_feedback"
branch_labels = None
depends_on = None


def upgrade() -> None:
    bind = op.get_bind()
    inspector = sa.inspect(bind)
    user_columns = {column["name"] for column in inspector.get_columns("users")}
    if "role" not in user_columns:
        op.add_column(
            "users",
            sa.Column("role", sa.String(length=24), nullable=False, server_default="user"),
        )
    if "is_active" not in user_columns:
        op.add_column(
            "users",
            sa.Column("is_active", sa.Boolean(), nullable=False, server_default=sa.true()),
        )

    if "admin_audit_events" not in inspector.get_table_names():
        op.create_table(
            "admin_audit_events",
            sa.Column("id", postgresql.UUID(as_uuid=True), primary_key=True, nullable=False),
            sa.Column("actor_user_id", postgresql.UUID(as_uuid=True), nullable=True),
            sa.Column("target_user_id", postgresql.UUID(as_uuid=True), nullable=True),
            sa.Column("action", sa.String(length=64), nullable=False),
            sa.Column("metadata", postgresql.JSONB(astext_type=sa.Text()), nullable=False),
            sa.Column("created_at", sa.DateTime(timezone=True), server_default=sa.func.now()),
            sa.ForeignKeyConstraint(["actor_user_id"], ["users.id"], ondelete="SET NULL"),
            sa.ForeignKeyConstraint(["target_user_id"], ["users.id"], ondelete="SET NULL"),
        )
        op.create_index(
            "ix_admin_audit_events_actor_user_id", "admin_audit_events", ["actor_user_id"]
        )
        op.create_index(
            "ix_admin_audit_events_target_user_id", "admin_audit_events", ["target_user_id"]
        )


def downgrade() -> None:
    bind = op.get_bind()
    inspector = sa.inspect(bind)
    if "admin_audit_events" in inspector.get_table_names():
        op.drop_index("ix_admin_audit_events_target_user_id", table_name="admin_audit_events")
        op.drop_index("ix_admin_audit_events_actor_user_id", table_name="admin_audit_events")
        op.drop_table("admin_audit_events")
    user_columns = {column["name"] for column in inspector.get_columns("users")}
    if "is_active" in user_columns:
        op.drop_column("users", "is_active")
    if "role" in user_columns:
        op.drop_column("users", "role")
