"""Track daily per-user food analysis usage."""
from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql

revision = "0002_food_analysis_usage"
down_revision = "0001_initial"
branch_labels = None
depends_on = None


def upgrade() -> None:
    # The original bootstrap migration calls Base.metadata.create_all(). On a
    # brand-new database it may already create tables added after that revision.
    if "food_analysis_usage" in sa.inspect(op.get_bind()).get_table_names():
        return
    op.create_table(
        "food_analysis_usage",
        sa.Column("id", postgresql.UUID(as_uuid=True), primary_key=True, nullable=False),
        sa.Column("user_id", postgresql.UUID(as_uuid=True), nullable=False),
        sa.Column("usage_date", sa.Date(), nullable=False),
        sa.Column("count", sa.Integer(), nullable=False, server_default="0"),
        sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
        sa.UniqueConstraint("user_id", "usage_date"),
    )
    op.create_index(
        "ix_food_analysis_usage_user_id", "food_analysis_usage", ["user_id"]
    )
    op.create_index(
        "ix_food_analysis_usage_usage_date", "food_analysis_usage", ["usage_date"]
    )


def downgrade() -> None:
    op.drop_index("ix_food_analysis_usage_usage_date", table_name="food_analysis_usage")
    op.drop_index("ix_food_analysis_usage_user_id", table_name="food_analysis_usage")
    op.drop_table("food_analysis_usage")
