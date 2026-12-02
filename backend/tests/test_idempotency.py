import asyncio
import os
from datetime import date
from decimal import Decimal
from uuid import UUID, uuid4

os.environ.setdefault("JWT_SECRET", "test-only-secret-value-with-more-than-32-chars")
os.environ.setdefault("GOOGLE_CLIENT_ID", "test-client-id.apps.googleusercontent.com")

import httpx
from alembic import command
from alembic.config import Config
from sqlalchemy import func, select
from sqlalchemy.dialects.postgresql import JSONB, UUID as PGUUID
from sqlalchemy.ext.asyncio import AsyncSession, async_sessionmaker, create_async_engine
from sqlalchemy.ext.compiler import compiles

from app import api as api_module
from app.db import get_db
from app.main import app
from app.models import Base, DailyNutrition, Meal, MealItem, User, WeightEntry
from app.security import issue_access_token


# Allow SQLAlchemy PostgreSQL column types to compile cleanly on SQLite in-memory test DBs.
@compiles(JSONB, "sqlite")
def _compile_jsonb_sqlite(_type, _compiler, **_kw):
    return "JSON"


@compiles(PGUUID, "sqlite")
def _compile_pguuid_sqlite(_type, _compiler, **_kw):
    return "CHAR(36)"


def _make_meal_body(
    *,
    client_id: str | None = None,
    name: str = "Pho Bo",
    calories: int = 520,
) -> dict:
    payload: dict = {
        "consumed_at": "2026-06-01T07:30:00+00:00",
        "nutrition_date": "2026-06-01",
        "meal_type": "breakfast",
        "items": [
            {
                "name": name,
                "serving": "1 bowl",
                "serving_grams": 450,
                "calories": calories,
                "protein": 32,
                "carbs": 58,
                "fat": 14,
            }
        ],
    }
    if client_id is not None:
        payload["client_id"] = client_id
    return payload


def _make_weight_body(
    *,
    client_id: str | None = None,
    weight_kg: float = 65.5,
    note: str | None = "morning",
) -> dict:
    payload: dict = {
        "recorded_on": "2026-06-01",
        "weight_kg": weight_kg,
        "note": note,
    }
    if client_id is not None:
        payload["client_id"] = client_id
    return payload


async def _create_test_env(tmp_path):
    db_file = tmp_path / "idempotency_test.sqlite3"
    engine = create_async_engine(
        f"sqlite+aiosqlite:///{db_file.as_posix()}",
        connect_args={"timeout": 15},
    )
    async with engine.begin() as conn:
        await conn.run_sync(Base.metadata.create_all)

    session_factory = async_sessionmaker(engine, expire_on_commit=False)

    async with session_factory() as session:
        user_a = User(
            id=uuid4(),
            email=f"user-a-{uuid4().hex[:8]}@example.com",
            display_name="User A",
            is_active=True,
        )
        user_b = User(
            id=uuid4(),
            email=f"user-b-{uuid4().hex[:8]}@example.com",
            display_name="User B",
            is_active=True,
        )
        session.add_all([user_a, user_b])
        await session.commit()

    async def override_get_db():
        async with session_factory() as session:
            yield session

    app.dependency_overrides[get_db] = override_get_db
    headers_a = {"Authorization": f"Bearer {issue_access_token(user_a.id)}"}
    headers_b = {"Authorization": f"Bearer {issue_access_token(user_b.id)}"}
    return engine, session_factory, user_a, user_b, headers_a, headers_b


async def _cleanup_test_env(engine):
    app.dependency_overrides.clear()
    await engine.dispose()


def _run(coro):
    return asyncio.run(coro)


def test_meals_idempotency_create_retry_and_header_fallback(tmp_path) -> None:
    async def scenario():
        engine, session_factory, user_a, _, headers_a, _ = await _create_test_env(tmp_path)
        try:
            transport = httpx.ASGITransport(app=app)
            async with httpx.AsyncClient(transport=transport, base_url="http://test") as client:
                cid_body = str(uuid4())
                res1 = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(client_id=cid_body, calories=520),
                    headers=headers_a,
                )
                assert res1.status_code == 201
                body1 = res1.json()
                assert set(body1.keys()) == {"id", "item_ids", "consumed_at", "status"}
                assert body1["status"] == "logged"
                assert len(body1["item_ids"]) == 1

                # Retry with the same client_id in body -> 200 and exact original payload.
                res2 = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(client_id=cid_body, name="Different", calories=999),
                    headers=headers_a,
                )
                assert res2.status_code == 200
                body2 = res2.json()
                assert body2["id"] == body1["id"]
                assert body2["item_ids"] == body1["item_ids"]
                assert body2["status"] == body1["status"]

                # Retry passing the same UUID only via Idempotency-Key header -> 200 & same meal.
                res3 = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(calories=777),
                    headers={**headers_a, "Idempotency-Key": cid_body},
                )
                assert res3.status_code == 200
                assert res3.json()["id"] == body1["id"]

                # Header-only create works when body.client_id is omitted.
                cid_header = str(uuid4())
                res_hdr1 = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(name="Bun Cha", calories=600),
                    headers={**headers_a, "Idempotency-Key": cid_header},
                )
                assert res_hdr1.status_code == 201
                res_hdr2 = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(name="Bun Cha", calories=600),
                    headers={**headers_a, "Idempotency-Key": cid_header},
                )
                assert res_hdr2.status_code == 200
                assert res_hdr2.json()["id"] == res_hdr1.json()["id"]

            async with session_factory() as session:
                meal_count = await session.scalar(
                    select(func.count(Meal.id)).where(Meal.user_id == user_a.id)
                )
                item_count = await session.scalar(select(func.count(MealItem.id)))
                daily = await session.scalar(
                    select(DailyNutrition).where(
                        DailyNutrition.user_id == user_a.id,
                        DailyNutrition.nutrition_date == date(2026, 6, 1),
                    )
                )
                assert meal_count == 2
                assert item_count == 2
                assert daily is not None
                assert daily.calories == 520 + 600
        finally:
            await _cleanup_test_env(engine)

    _run(scenario())


def test_weight_idempotency_create_retry_and_header_fallback(tmp_path) -> None:
    async def scenario():
        engine, session_factory, user_a, _, headers_a, _ = await _create_test_env(tmp_path)
        try:
            transport = httpx.ASGITransport(app=app)
            async with httpx.AsyncClient(transport=transport, base_url="http://test") as client:
                cid = str(uuid4())
                res1 = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(client_id=cid, weight_kg=65.5, note="morning"),
                    headers=headers_a,
                )
                assert res1.status_code == 201
                body1 = res1.json()
                # Verify response schema stays unchanged (no client_id leaked).
                assert set(body1.keys()) == {"id", "recorded_on", "weight_kg", "note"}
                assert Decimal(str(body1["weight_kg"])) == Decimal("65.5")

                # Duplicate retry via body returns 200 with exact original record.
                res2 = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(client_id=cid, weight_kg=72.0, note="changed"),
                    headers=headers_a,
                )
                assert res2.status_code == 200
                assert res2.json() == body1

                # Duplicate retry via Idempotency-Key header returns 200 with exact original record.
                res3 = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(weight_kg=75.0, note="hdr"),
                    headers={**headers_a, "Idempotency-Key": cid},
                )
                assert res3.status_code == 200
                assert res3.json() == body1

            async with session_factory() as session:
                count = await session.scalar(
                    select(func.count(WeightEntry.id)).where(WeightEntry.user_id == user_a.id)
                )
                refreshed_user = await session.get(User, user_a.id)
                assert count == 1
                assert refreshed_user is not None
                assert Decimal(str(refreshed_user.weight_kg)) == Decimal("65.5")
        finally:
            await _cleanup_test_env(engine)

    _run(scenario())


def test_parallel_race_condition_meals_and_weight(tmp_path, monkeypatch) -> None:
    async def scenario():
        engine, session_factory, user_a, _, headers_a, _ = await _create_test_env(tmp_path)
        try:
            # Force BOTH concurrent meal requests past the fast-path pre-check
            # so both hit INSERT and the loser MUST recover via IntegrityError!
            meal_barrier = asyncio.Barrier(2)
            original_lookup = api_module._meal_payload_by_client_id
            precheck_calls = 0

            async def barrier_lookup(db: AsyncSession, user_id: UUID, client_id: UUID):
                nonlocal precheck_calls
                result = await original_lookup(db, user_id, client_id)
                if result is None and precheck_calls < 2:
                    precheck_calls += 1
                    await meal_barrier.wait()
                return result

            monkeypatch.setattr(api_module, "_meal_payload_by_client_id", barrier_lookup)

            transport = httpx.ASGITransport(app=app)
            async with httpx.AsyncClient(transport=transport, base_url="http://test") as client:
                meal_cid = str(uuid4())
                meal_r1, meal_r2 = await asyncio.gather(
                    client.post(
                        "/api/v1/me/meals",
                        json=_make_meal_body(client_id=meal_cid, calories=500),
                        headers=headers_a,
                    ),
                    client.post(
                        "/api/v1/me/meals",
                        json=_make_meal_body(client_id=meal_cid, calories=500),
                        headers=headers_a,
                    ),
                )
                assert sorted([meal_r1.status_code, meal_r2.status_code]) == [200, 201]
                assert meal_r1.json()["id"] == meal_r2.json()["id"]
                assert meal_r1.json()["item_ids"] == meal_r2.json()["item_ids"]

                # Now simulate the exact same race condition for POST /api/v1/me/weight.
                weight_barrier = asyncio.Barrier(2)
                original_scalar = AsyncSession.scalar
                weight_prechecks = 0

                async def barrier_scalar(self, statement, *args, **kwargs):
                    nonlocal weight_prechecks
                    res = await original_scalar(self, statement, *args, **kwargs)
                    if (
                        res is None
                        and weight_prechecks < 2
                        and "weight_entries.client_id" in str(statement)
                    ):
                        weight_prechecks += 1
                        await weight_barrier.wait()
                    return res

                monkeypatch.setattr(AsyncSession, "scalar", barrier_scalar)

                weight_cid = str(uuid4())
                w_r1, w_r2 = await asyncio.gather(
                    client.post(
                        "/api/v1/me/weight",
                        json=_make_weight_body(client_id=weight_cid, weight_kg=64.0),
                        headers=headers_a,
                    ),
                    client.post(
                        "/api/v1/me/weight",
                        json=_make_weight_body(client_id=weight_cid, weight_kg=64.0),
                        headers=headers_a,
                    ),
                )
                assert sorted([w_r1.status_code, w_r2.status_code]) == [200, 201]
                assert w_r1.json() == w_r2.json()

            async with session_factory() as session:
                meal_count = await session.scalar(
                    select(func.count(Meal.id)).where(Meal.user_id == user_a.id)
                )
                weight_count = await session.scalar(
                    select(func.count(WeightEntry.id)).where(WeightEntry.user_id == user_a.id)
                )
                assert meal_count == 1
                assert weight_count == 1
        finally:
            await _cleanup_test_env(engine)

    _run(scenario())


def test_two_users_same_client_id_are_isolated(tmp_path) -> None:
    async def scenario():
        engine, session_factory, user_a, user_b, headers_a, headers_b = await _create_test_env(
            tmp_path
        )
        try:
            transport = httpx.ASGITransport(app=app)
            async with httpx.AsyncClient(transport=transport, base_url="http://test") as client:
                shared_meal_cid = str(uuid4())
                meal_a = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(client_id=shared_meal_cid, name="User A Meal"),
                    headers=headers_a,
                )
                meal_b = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(client_id=shared_meal_cid, name="User B Meal"),
                    headers=headers_b,
                )
                assert meal_a.status_code == 201
                assert meal_b.status_code == 201
                assert meal_a.json()["id"] != meal_b.json()["id"]

                # Retrying as User A still returns User A's meal.
                meal_a_retry = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(client_id=shared_meal_cid),
                    headers=headers_a,
                )
                assert meal_a_retry.status_code == 200
                assert meal_a_retry.json()["id"] == meal_a.json()["id"]

                shared_weight_cid = str(uuid4())
                weight_a = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(client_id=shared_weight_cid, weight_kg=60.0),
                    headers=headers_a,
                )
                weight_b = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(client_id=shared_weight_cid, weight_kg=80.0),
                    headers=headers_b,
                )
                assert weight_a.status_code == 201
                assert weight_b.status_code == 201
                assert weight_a.json()["id"] != weight_b.json()["id"]

            async with session_factory() as session:
                assert await session.scalar(select(func.count(Meal.id))) == 2
                assert await session.scalar(select(func.count(WeightEntry.id))) == 2
        finally:
            await _cleanup_test_env(engine)

    _run(scenario())


def test_without_client_id_backward_compatible_allows_multiple_rows(tmp_path) -> None:
    async def scenario():
        engine, session_factory, user_a, _, headers_a, _ = await _create_test_env(tmp_path)
        try:
            transport = httpx.ASGITransport(app=app)
            async with httpx.AsyncClient(transport=transport, base_url="http://test") as client:
                m1 = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(),
                    headers=headers_a,
                )
                m2 = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(),
                    headers=headers_a,
                )
                assert m1.status_code == 201
                assert m2.status_code == 201
                assert m1.json()["id"] != m2.json()["id"]

                w1 = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(),
                    headers=headers_a,
                )
                w2 = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(),
                    headers=headers_a,
                )
                assert w1.status_code == 201
                assert w2.status_code == 201
                assert w1.json()["id"] != w2.json()["id"]

            async with session_factory() as session:
                assert (
                    await session.scalar(
                        select(func.count(Meal.id)).where(Meal.user_id == user_a.id)
                    )
                    == 2
                )
                assert (
                    await session.scalar(
                        select(func.count(WeightEntry.id)).where(WeightEntry.user_id == user_a.id)
                    )
                    == 2
                )
        finally:
            await _cleanup_test_env(engine)

    _run(scenario())


def test_invalid_uuid_rejected_with_422_for_body_and_header(tmp_path) -> None:
    async def scenario():
        engine, session_factory, user_a, _, headers_a, _ = await _create_test_env(tmp_path)
        try:
            transport = httpx.ASGITransport(app=app)
            async with httpx.AsyncClient(transport=transport, base_url="http://test") as client:
                # Invalid body client_id -> 422
                bad_meal_body = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(client_id="not-a-uuid"),
                    headers=headers_a,
                )
                bad_weight_body = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(client_id="12345-invalid"),
                    headers=headers_a,
                )
                assert bad_meal_body.status_code == 422
                assert bad_weight_body.status_code == 422

                # Invalid Idempotency-Key header -> 422
                bad_meal_hdr = await client.post(
                    "/api/v1/me/meals",
                    json=_make_meal_body(),
                    headers={**headers_a, "Idempotency-Key": "invalid-uuid-header"},
                )
                bad_weight_hdr = await client.post(
                    "/api/v1/me/weight",
                    json=_make_weight_body(),
                    headers={**headers_a, "Idempotency-Key": "invalid-uuid-header"},
                )
                assert bad_meal_hdr.status_code == 422
                assert bad_weight_hdr.status_code == 422

            async with session_factory() as session:
                assert await session.scalar(select(func.count(Meal.id))) == 0
                assert await session.scalar(select(func.count(WeightEntry.id))) == 0
        finally:
            await _cleanup_test_env(engine)

    _run(scenario())


def test_alembic_0008_offline_sql_uses_concurrently_and_partial_unique_index(capsys) -> None:
    alembic_ini = os.path.join(os.path.dirname(__file__), "..", "alembic.ini")
    cfg = Config(os.path.abspath(alembic_ini))
    cfg.set_main_option("script_location", os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "migrations")))

    command.upgrade(cfg, "0007_extended_profile:0008_idempotency_client_id", sql=True)
    upgrade_sql = capsys.readouterr().out
    assert "ALTER TABLE meals ADD COLUMN IF NOT EXISTS client_id UUID" in upgrade_sql
    assert "ALTER TABLE weight_entries ADD COLUMN IF NOT EXISTS client_id UUID" in upgrade_sql
    assert "CREATE UNIQUE INDEX CONCURRENTLY IF NOT EXISTS uq_meals_user_client_id" in upgrade_sql
    assert "WHERE client_id IS NOT NULL" in upgrade_sql
    assert (
        "CREATE UNIQUE INDEX CONCURRENTLY IF NOT EXISTS uq_weight_entries_user_client_id"
        in upgrade_sql
    )

    command.downgrade(cfg, "0008_idempotency_client_id:0007_extended_profile", sql=True)
    downgrade_sql = capsys.readouterr().out
    assert "DROP INDEX CONCURRENTLY IF EXISTS uq_weight_entries_user_client_id" in downgrade_sql
    assert "DROP INDEX CONCURRENTLY IF EXISTS uq_meals_user_client_id" in downgrade_sql
    assert "ALTER TABLE weight_entries DROP COLUMN IF EXISTS client_id" in downgrade_sql
    assert "ALTER TABLE meals DROP COLUMN IF EXISTS client_id" in downgrade_sql
