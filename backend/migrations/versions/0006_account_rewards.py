"""Persist streaks, diamonds, chests, and streak shields per account."""

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql

revision = "0006_account_rewards"
down_revision = "0005_user_subscriptions"
branch_labels = None
depends_on = None


def upgrade() -> None:
    tables = set(sa.inspect(op.get_bind()).get_table_names())
    if "user_reward_states" not in tables:
        op.create_table(
            "user_reward_states",
            sa.Column("user_id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("diamonds", sa.Integer(), server_default="0", nullable=False),
            sa.Column("streak_shields", sa.Integer(), server_default="0", nullable=False),
            sa.Column("updated_at", sa.DateTime(timezone=True), server_default=sa.func.now(), nullable=False),
            sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
            sa.PrimaryKeyConstraint("user_id"),
        )
    if "reward_activity_days" not in tables:
        op.create_table(
            "reward_activity_days",
            sa.Column("id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("user_id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("activity_date", sa.Date(), nullable=False),
            sa.Column("meal_periods", postgresql.JSONB(astext_type=sa.Text()), server_default="[]", nullable=False),
            sa.Column("created_at", sa.DateTime(timezone=True), server_default=sa.func.now(), nullable=False),
            sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
            sa.PrimaryKeyConstraint("id"),
            sa.UniqueConstraint("user_id", "activity_date", name="uq_reward_activity_user_date"),
        )
        op.create_index("ix_reward_activity_days_user_id", "reward_activity_days", ["user_id"])
        op.create_index("ix_reward_activity_days_activity_date", "reward_activity_days", ["activity_date"])
    if "reward_chest_claims" not in tables:
        op.create_table(
            "reward_chest_claims",
            sa.Column("id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("user_id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("reward_date", sa.Date(), nullable=False),
            sa.Column("chest_type", sa.String(length=24), nullable=False),
            sa.Column("diamonds_awarded", sa.Integer(), server_default="5", nullable=False),
            sa.Column("claimed_at", sa.DateTime(timezone=True), server_default=sa.func.now(), nullable=False),
            sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
            sa.PrimaryKeyConstraint("id"),
            sa.UniqueConstraint("user_id", "reward_date", "chest_type", name="uq_reward_chest_user_date_type"),
        )
        op.create_index("ix_reward_chest_claims_user_id", "reward_chest_claims", ["user_id"])
        op.create_index("ix_reward_chest_claims_reward_date", "reward_chest_claims", ["reward_date"])
    if "reward_milestone_claims" not in tables:
        op.create_table(
            "reward_milestone_claims",
            sa.Column("id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("user_id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("milestone_days", sa.Integer(), nullable=False),
            sa.Column("diamonds_awarded", sa.Integer(), nullable=False),
            sa.Column("claimed_at", sa.DateTime(timezone=True), server_default=sa.func.now(), nullable=False),
            sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
            sa.PrimaryKeyConstraint("id"),
            sa.UniqueConstraint("user_id", "milestone_days", name="uq_reward_milestone_user_days"),
        )
        op.create_index("ix_reward_milestone_claims_user_id", "reward_milestone_claims", ["user_id"])
    if "reward_shield_usage" not in tables:
        op.create_table(
            "reward_shield_usage",
            sa.Column("id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("user_id", postgresql.UUID(as_uuid=True), nullable=False),
            sa.Column("protected_date", sa.Date(), nullable=False),
            sa.Column("consumed_at", sa.DateTime(timezone=True), server_default=sa.func.now(), nullable=False),
            sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
            sa.PrimaryKeyConstraint("id"),
            sa.UniqueConstraint("user_id", "protected_date", name="uq_reward_shield_user_date"),
        )
        op.create_index("ix_reward_shield_usage_user_id", "reward_shield_usage", ["user_id"])
        op.create_index("ix_reward_shield_usage_protected_date", "reward_shield_usage", ["protected_date"])

    # Preserve existing logged days when users upgrade to the server-synced rewards.
    op.execute(sa.text("""
        INSERT INTO reward_activity_days (id, user_id, activity_date, meal_periods)
        SELECT gen_random_uuid(), user_id, nutrition_date,
               jsonb_agg(DISTINCT period)
        FROM (
            SELECT user_id, nutrition_date,
                   CASE
                     WHEN lower(meal_type) = 'breakfast' THEN 'morning'
                     WHEN lower(meal_type) IN ('lunch', 'snack') THEN 'midday'
                     WHEN lower(meal_type) = 'dinner' THEN 'evening'
                     WHEN extract(hour from consumed_at AT TIME ZONE 'Asia/Ho_Chi_Minh') < 12 THEN 'morning'
                     WHEN extract(hour from consumed_at AT TIME ZONE 'Asia/Ho_Chi_Minh') < 18 THEN 'midday'
                     ELSE 'evening'
                   END AS period
            FROM meals
        ) meal_periods
        GROUP BY user_id, nutrition_date
        ON CONFLICT (user_id, activity_date) DO NOTHING
    """))
    op.execute(sa.text("""
        INSERT INTO user_reward_states (user_id, diamonds, streak_shields)
        SELECT DISTINCT user_id, 0, 0 FROM meals
        ON CONFLICT (user_id) DO NOTHING
    """))


def downgrade() -> None:
    tables = set(sa.inspect(op.get_bind()).get_table_names())
    for table, indexes in (
        ("reward_shield_usage", ("ix_reward_shield_usage_protected_date", "ix_reward_shield_usage_user_id")),
        ("reward_milestone_claims", ("ix_reward_milestone_claims_user_id",)),
        ("reward_chest_claims", ("ix_reward_chest_claims_reward_date", "ix_reward_chest_claims_user_id")),
        ("reward_activity_days", ("ix_reward_activity_days_activity_date", "ix_reward_activity_days_user_id")),
    ):
        if table in tables:
            for index in indexes:
                op.drop_index(index, table_name=table)
            op.drop_table(table)
    if "user_reward_states" in tables:
        op.drop_table("user_reward_states")
