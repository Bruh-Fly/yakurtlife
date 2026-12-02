"""Add client_id idempotency columns and partial unique indexes to meals and weight_entries."""

from alembic import op
import sqlalchemy as sa

revision = "0008_idempotency_client_id"
down_revision = "0007_extended_profile"
branch_labels = None
depends_on = None


def _is_postgresql() -> bool:
    return op.get_context().dialect.name == "postgresql"


def _has_column(table_name: str, column_name: str) -> bool:
    if op.get_context().as_sql:
        return False
    columns = {c["name"] for c in sa.inspect(op.get_bind()).get_columns(table_name)}
    return column_name in columns


def upgrade() -> None:
    if _is_postgresql():
        # Adding a nullable column without a default is metadata-only in PostgreSQL 11+.
        op.execute(sa.text("ALTER TABLE meals ADD COLUMN IF NOT EXISTS client_id UUID"))
        op.execute(sa.text("ALTER TABLE weight_entries ADD COLUMN IF NOT EXISTS client_id UUID"))
        # CONCURRENTLY builds partial unique indexes without blocking concurrent writes.
        with op.get_context().autocommit_block():
            op.execute(
                sa.text(
                    "CREATE UNIQUE INDEX CONCURRENTLY IF NOT EXISTS uq_meals_user_client_id "
                    "ON meals (user_id, client_id) WHERE client_id IS NOT NULL"
                )
            )
            op.execute(
                sa.text(
                    "CREATE UNIQUE INDEX CONCURRENTLY IF NOT EXISTS "
                    "uq_weight_entries_user_client_id "
                    "ON weight_entries (user_id, client_id) WHERE client_id IS NOT NULL"
                )
            )
    else:
        if not _has_column("meals", "client_id"):
            op.add_column("meals", sa.Column("client_id", sa.String(length=36), nullable=True))
        if not _has_column("weight_entries", "client_id"):
            op.add_column(
                "weight_entries",
                sa.Column("client_id", sa.String(length=36), nullable=True),
            )
        op.execute(
            sa.text(
                "CREATE UNIQUE INDEX IF NOT EXISTS uq_meals_user_client_id "
                "ON meals (user_id, client_id) WHERE client_id IS NOT NULL"
            )
        )
        op.execute(
            sa.text(
                "CREATE UNIQUE INDEX IF NOT EXISTS uq_weight_entries_user_client_id "
                "ON weight_entries (user_id, client_id) WHERE client_id IS NOT NULL"
            )
        )


def downgrade() -> None:
    if _is_postgresql():
        with op.get_context().autocommit_block():
            op.execute(
                sa.text("DROP INDEX CONCURRENTLY IF EXISTS uq_weight_entries_user_client_id")
            )
            op.execute(sa.text("DROP INDEX CONCURRENTLY IF EXISTS uq_meals_user_client_id"))
        op.execute(sa.text("ALTER TABLE weight_entries DROP COLUMN IF EXISTS client_id"))
        op.execute(sa.text("ALTER TABLE meals DROP COLUMN IF EXISTS client_id"))
    else:
        op.execute(sa.text("DROP INDEX IF EXISTS uq_weight_entries_user_client_id"))
        op.execute(sa.text("DROP INDEX IF EXISTS uq_meals_user_client_id"))
        if _has_column("weight_entries", "client_id"):
            op.drop_column("weight_entries", "client_id")
        if _has_column("meals", "client_id"):
            op.drop_column("meals", "client_id")
