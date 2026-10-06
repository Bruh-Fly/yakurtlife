"""Add profile fields used by settings and goals screens."""

from alembic import op
import sqlalchemy as sa

revision = "0007_extended_profile"
down_revision = "0006_account_rewards"
branch_labels = None
depends_on = None


def upgrade() -> None:
    columns = {column["name"] for column in sa.inspect(op.get_bind()).get_columns("users")}
    additions = (
        ("first_name", sa.String(length=80), ""),
        ("last_name", sa.String(length=80), ""),
        ("city", sa.String(length=120), ""),
        ("birth_date", sa.Date(), None),
        ("food_country", sa.String(length=80), "Vietnamese"),
        ("unit_system", sa.String(length=16), "metric"),
        ("steps_goal", sa.Integer(), "10000"),
    )
    for name, column_type, default in additions:
        if name not in columns:
            op.add_column(
                "users",
                sa.Column(
                    name,
                    column_type,
                    nullable=name == "birth_date",
                    server_default=default,
                ),
            )
    op.execute(sa.text("""
        UPDATE users
        SET first_name = split_part(trim(display_name), ' ', 1),
            last_name = CASE
                WHEN strpos(trim(display_name), ' ') > 0
                THEN substring(trim(display_name) FROM strpos(trim(display_name), ' ') + 1)
                ELSE ''
            END
        WHERE trim(display_name) <> '' AND first_name = '' AND last_name = ''
    """))


def downgrade() -> None:
    columns = {column["name"] for column in sa.inspect(op.get_bind()).get_columns("users")}
    for name in ("steps_goal", "unit_system", "food_country", "birth_date", "city", "last_name", "first_name"):
        if name in columns:
            op.drop_column("users", name)
