"""Store explicit user feedback on food analysis quality."""
from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql

revision = "0003_food_analysis_feedback"
down_revision = "0002_food_analysis_usage"
branch_labels = None
depends_on = None


def upgrade() -> None:
    # The legacy bootstrap uses current Base.metadata, so fresh databases can
    # already contain tables added after revision 0001.
    if "food_analysis_feedback" in sa.inspect(op.get_bind()).get_table_names():
        return
    op.create_table(
        "food_analysis_feedback",
        sa.Column("id", postgresql.UUID(as_uuid=True), primary_key=True, nullable=False),
        sa.Column("analysis_id", postgresql.UUID(as_uuid=True), nullable=False),
        sa.Column("user_id", postgresql.UUID(as_uuid=True), nullable=False),
        sa.Column("accurate", sa.Boolean(), nullable=False),
        sa.Column("reason", sa.String(length=24), nullable=True),
        sa.Column("created_at", sa.DateTime(timezone=True), server_default=sa.func.now()),
        sa.ForeignKeyConstraint(
            ["analysis_id"], ["food_analysis_results.id"], ondelete="CASCADE"
        ),
        sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
        sa.UniqueConstraint("analysis_id"),
    )
    op.create_index(
        "ix_food_analysis_feedback_analysis_id", "food_analysis_feedback", ["analysis_id"]
    )
    op.create_index(
        "ix_food_analysis_feedback_user_id", "food_analysis_feedback", ["user_id"]
    )


def downgrade() -> None:
    op.drop_index("ix_food_analysis_feedback_user_id", table_name="food_analysis_feedback")
    op.drop_index("ix_food_analysis_feedback_analysis_id", table_name="food_analysis_feedback")
    op.drop_table("food_analysis_feedback")
