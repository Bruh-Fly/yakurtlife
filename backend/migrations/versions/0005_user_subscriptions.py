"""Store verified Google Play subscription entitlements."""

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql

revision = "0005_user_subscriptions"
down_revision = "0004_admin_roles_and_audit"
branch_labels = None
depends_on = None


def upgrade() -> None:
    if "user_subscriptions" in sa.inspect(op.get_bind()).get_table_names():
        return
    op.create_table(
        "user_subscriptions",
        sa.Column("id", postgresql.UUID(as_uuid=True), primary_key=True, nullable=False),
        sa.Column("user_id", postgresql.UUID(as_uuid=True), nullable=False),
        sa.Column("store", sa.String(length=24), nullable=False, server_default="google_play"),
        sa.Column("product_id", sa.String(length=120), nullable=False),
        sa.Column("purchase_token_hash", sa.String(length=64), nullable=False),
        sa.Column("status", sa.String(length=32), nullable=False),
        sa.Column("expires_at", sa.DateTime(timezone=True), nullable=True),
        sa.Column("updated_at", sa.DateTime(timezone=True), server_default=sa.func.now()),
        sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
        sa.UniqueConstraint("user_id", "store", name="uq_user_subscriptions_user_store"),
        sa.UniqueConstraint("purchase_token_hash", name="uq_user_subscriptions_purchase_token_hash"),
    )
    op.create_index("ix_user_subscriptions_user_id", "user_subscriptions", ["user_id"])


def downgrade() -> None:
    if "user_subscriptions" in sa.inspect(op.get_bind()).get_table_names():
        op.drop_index("ix_user_subscriptions_user_id", table_name="user_subscriptions")
        op.drop_table("user_subscriptions")
