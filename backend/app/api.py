import asyncio
import base64
import hashlib
import hmac
import json
import logging
import time
from datetime import UTC, date, datetime, time as datetime_time, timedelta
from uuid import UUID
from zoneinfo import ZoneInfo

from fastapi import APIRouter, Depends, File, Header, HTTPException, Response, UploadFile, status
from sqlalchemy import delete, func, select, update
from sqlalchemy.dialects.postgresql import insert as pg_insert
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from app.db import get_db
from app.core.config import get_settings
from app.food_image import normalize_food_image
from app.models import (
    AdminAuditEvent,
    AuthIdentity,
    AuthSession,
    DailyNutrition,
    FoodAnalysis as FoodAnalysisRow,
    FoodAnalysisFeedback,
    FoodAnalysisUsage,
    Meal,
    MealItem,
    RewardActivityDay,
    RewardChestClaim,
    RewardMilestoneClaim,
    RewardShieldUsage,
    User,
    UserRewardState,
    UserSubscription,
    WeightEntry,
)
from app.play_billing import (
    InvalidPlayPurchase,
    PlayBillingUnavailable,
    is_play_billing_configured,
    fetch_subscription_purchase,
    verify_and_acknowledge_subscription,
    verify_pubsub_push_token,
)
from app.recognition.factory import get_food_recognition_service
from app.recognition.groq import GroqFoodRecognitionService
from app.schemas import (
    AdminUserRoleIn,
    AdminUserStatusIn,
    AccountDeletionRequest,
    FoodAnalysisOut,
    FoodAnalysisFeedbackIn,
    DailyNutritionOut,
    GoogleLoginRequest,
    GooglePlaySubscriptionVerifyIn,
    MealCreate,
    MealItemUpdate,
    NutritionGoalsIn,
    RecipeTranslationIn,
    RecipeTranslationOut,
    RecipeTitlesTranslationIn,
    RecipeTitlesTranslationOut,
    RefreshRequest,
    TokenPair,
    UserProfileIn,
    UserProfileOut,
    WeightEntryIn,
    WeightEntryOut,
)
from app.security import (
    create_refresh_token,
    current_user,
    decode_token,
    hash_refresh_token,
    issue_access_token,
    verify_google_id_token,
)

router = APIRouter(prefix="/api/v1")
logger = logging.getLogger(__name__)
BUSINESS_TIMEZONE = ZoneInfo("Asia/Ho_Chi_Minh")
REWARD_MILESTONES = {3: 10, 7: 25, 14: 50, 30: 100, 60: 200, 100: 400}
CHEST_DIAMONDS = 5
STREAK_SHIELD_COST = 60
MAX_STREAK_SHIELDS = 2


async def _ensure_reward_state(db: AsyncSession, user_id: UUID) -> UserRewardState:
    await db.execute(
        pg_insert(UserRewardState)
        .values(user_id=user_id)
        .on_conflict_do_nothing(index_elements=[UserRewardState.user_id])
    )
    return await db.scalar(
        select(UserRewardState)
        .where(UserRewardState.user_id == user_id)
        .with_for_update()
    )


async def _reward_dates(db: AsyncSession, user_id: UUID) -> tuple[set[date], set[date]]:
    active = set((await db.scalars(
        select(RewardActivityDay.activity_date).where(RewardActivityDay.user_id == user_id)
    )).all())
    protected = set((await db.scalars(
        select(RewardShieldUsage.protected_date).where(RewardShieldUsage.user_id == user_id)
    )).all())
    return active, protected


def _streak_values(active: set[date], protected: set[date]) -> tuple[int, int]:
    days = active | protected
    today = datetime.now(BUSINESS_TIMEZONE).date()
    cursor = today if today in days else today - timedelta(days=1)
    current = 0
    while cursor in days:
        current += 1
        cursor -= timedelta(days=1)
    longest = run = 0
    previous = None
    for day in sorted(days):
        run = run + 1 if previous and (day - previous).days == 1 else 1
        longest = max(longest, run)
        previous = day
    return current, longest


async def _maybe_protect_missed_day(
    db: AsyncSession, user_id: UUID, state: UserRewardState, active: set[date], protected: set[date]
) -> None:
    today = datetime.now(BUSINESS_TIMEZONE).date()
    yesterday, two_days_ago = today - timedelta(days=1), today - timedelta(days=2)
    if state.streak_shields > 0 and today in active and yesterday not in active | protected and two_days_ago in active | protected:
        db.add(RewardShieldUsage(user_id=user_id, protected_date=yesterday))
        state.streak_shields -= 1
        protected.add(yesterday)


async def _award_milestones(db: AsyncSession, user_id: UUID, state: UserRewardState, active: set[date], protected: set[date]) -> None:
    current, _ = _streak_values(active, protected)
    existing = set((await db.scalars(
        select(RewardMilestoneClaim.milestone_days).where(RewardMilestoneClaim.user_id == user_id)
    )).all())
    for days, diamonds in REWARD_MILESTONES.items():
        if current >= days and days not in existing:
            db.add(RewardMilestoneClaim(user_id=user_id, milestone_days=days, diamonds_awarded=diamonds))
            state.diamonds += diamonds


async def _reward_snapshot(db: AsyncSession, user_id: UUID) -> dict:
    state = await db.get(UserRewardState, user_id)
    if state is None:
        state = UserRewardState(user_id=user_id)
        db.add(state)
        await db.flush()
    active, protected = await _reward_dates(db, user_id)
    current, longest = _streak_values(active, protected)
    await _award_milestones(db, user_id, state, active, protected)
    periods = {str(row.activity_date): row.meal_periods for row in (await db.scalars(
        select(RewardActivityDay).where(RewardActivityDay.user_id == user_id)
    )).all()}
    claims = (await db.execute(select(RewardChestClaim.reward_date, RewardChestClaim.chest_type).where(
        RewardChestClaim.user_id == user_id
    ))).all()
    claimed = {f"{day}:{period}" for day, period in claims}
    return {
        "diamonds": state.diamonds,
        "streak_shields": state.streak_shields,
        "current_streak": current,
        "longest_streak": longest,
        "activity_dates": [day.isoformat() for day in sorted(active)],
        "shielded_dates": [day.isoformat() for day in sorted(protected)],
        "chest_periods": periods,
        "claimed_chests": sorted(claimed),
    }


@router.get("/me/rewards")
async def get_rewards(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)) -> dict:
    state = await _ensure_reward_state(db, user.id)
    active, protected = await _reward_dates(db, user.id)
    await _maybe_protect_missed_day(db, user.id, state, active, protected)
    result = await _reward_snapshot(db, user.id)
    await db.commit()
    return result


@router.post("/me/rewards/chests/{chest_type}/claim")
async def claim_reward_chest(
    chest_type: str,
    body: dict,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> dict:
    if chest_type not in {"morning", "midday", "evening"}:
        raise HTTPException(status_code=422, detail="Unknown chest type")
    try:
        reward_date = date.fromisoformat(body.get("date", ""))
    except (TypeError, ValueError):
        raise HTTPException(status_code=422, detail="A valid reward date is required")
    state = await _ensure_reward_state(db, user.id)
    activity = await db.scalar(select(RewardActivityDay).where(
        RewardActivityDay.user_id == user.id,
        RewardActivityDay.activity_date == reward_date,
    ))
    if activity is None or chest_type not in (activity.meal_periods or []):
        raise HTTPException(status_code=409, detail="This chest is still locked")
    existing = await db.scalar(select(RewardChestClaim.id).where(
        RewardChestClaim.user_id == user.id,
        RewardChestClaim.reward_date == reward_date,
        RewardChestClaim.chest_type == chest_type,
    ))
    if existing:
        raise HTTPException(status_code=409, detail="This chest was already claimed")
    db.add(RewardChestClaim(user_id=user.id, reward_date=reward_date, chest_type=chest_type))
    state.diamonds += CHEST_DIAMONDS
    await db.flush()
    result = await _reward_snapshot(db, user.id)
    await db.commit()
    return result


@router.post("/me/rewards/streak-shields")
async def buy_reward_shield(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)) -> dict:
    state = await _ensure_reward_state(db, user.id)
    if state.diamonds < STREAK_SHIELD_COST:
        raise HTTPException(status_code=409, detail="Not enough diamonds")
    if state.streak_shields >= MAX_STREAK_SHIELDS:
        raise HTTPException(status_code=409, detail="Streak shield inventory is full")
    state.diamonds -= STREAK_SHIELD_COST
    state.streak_shields += 1
    await db.flush()
    result = await _reward_snapshot(db, user.id)
    await db.commit()
    return result


def require_admin_roles(*allowed_roles: str):
    async def authorize(user: User = Depends(current_user)) -> User:
        if user.role not in allowed_roles:
            raise HTTPException(status_code=403, detail="Admin permission required")
        return user

    return authorize


async def _record_admin_action(
    db: AsyncSession,
    actor_id: UUID,
    action: str,
    *,
    target_id: UUID | None = None,
    metadata: dict | None = None,
) -> None:
    db.add(
        AdminAuditEvent(
            actor_user_id=actor_id,
            target_user_id=target_id,
            action=action,
            metadata_json=metadata or {},
        )
    )


def _play_billing_account_id(user_id: UUID) -> str:
    secret = get_settings().google_play_account_binding_secret.encode("utf-8")
    value = hmac.new(secret, f"yakurtlife-play:{user_id}".encode(), hashlib.sha256).hexdigest()
    return value[:64]


async def _pro_entitlement(db: AsyncSession, user_id: UUID) -> UserSubscription | None:
    subscription = await db.scalar(
        select(UserSubscription).where(
            UserSubscription.user_id == user_id,
            UserSubscription.store == "google_play",
        )
    )
    if (
        subscription is None
        or subscription.status not in {"active", "grace_period", "canceled"}
        or subscription.expires_at is None
        or subscription.expires_at <= datetime.now(UTC)
    ):
        return None
    return subscription


@router.post("/auth/google", response_model=TokenPair)
async def google_login(body: GoogleLoginRequest, db: AsyncSession = Depends(get_db)) -> TokenPair:
    claims = await asyncio.to_thread(verify_google_id_token, body.id_token)
    subject = claims["sub"]
    identity = await db.scalar(
        select(AuthIdentity).where(
            AuthIdentity.provider == "google",
            AuthIdentity.provider_subject == subject,
        )
    )
    if identity:
        user = await db.get(User, identity.user_id)
    else:
        email = claims.get("email", "")
        user = await db.scalar(select(User).where(User.email == email))
        if user is None:
            user = User(
                email=email,
                display_name=claims.get("name", ""),
                photo_url=claims.get("picture"),
            )
            db.add(user)
            await db.flush()
        db.add(AuthIdentity(user_id=user.id, provider_subject=subject))
    if user is None:
        raise HTTPException(status_code=401, detail="Google identity is not linked to a user")
    configured_owners = {
        email.strip().lower()
        for email in (
            get_settings().super_admin_emails + "," + get_settings().business_admin_emails
        ).split(",")
        if email.strip()
    }
    if user.email.lower() in configured_owners:
        user.role = "owner"
    if not user.is_active:
        raise HTTPException(status_code=403, detail="This YakurtLife account is disabled")
    raw_refresh, refresh_hash, expiry = create_refresh_token(user.id)
    db.add(AuthSession(user_id=user.id, refresh_token_hash=refresh_hash, expires_at=expiry))
    await db.commit()
    return TokenPair(access_token=issue_access_token(user.id), refresh_token=raw_refresh)


@router.post("/auth/refresh", response_model=TokenPair)
async def refresh_session(body: RefreshRequest, db: AsyncSession = Depends(get_db)) -> TokenPair:
    user_id = decode_token(body.refresh_token, "refresh")
    session = await db.scalar(
        select(AuthSession).where(
            AuthSession.refresh_token_hash == hash_refresh_token(body.refresh_token),
            AuthSession.user_id == user_id,
        )
    )
    now = datetime.now(UTC)
    if session is None or session.revoked or session.expires_at <= now:
        raise HTTPException(status_code=401, detail="Refresh session is invalid or expired")
    user = await db.get(User, user_id)
    if user is None or not user.is_active:
        raise HTTPException(status_code=401, detail="User account is unavailable")
    session.revoked = True
    raw_refresh, refresh_hash, expiry = create_refresh_token(user_id)
    db.add(AuthSession(user_id=user_id, refresh_token_hash=refresh_hash, expires_at=expiry))
    await db.commit()
    return TokenPair(access_token=issue_access_token(user_id), refresh_token=raw_refresh)


@router.post("/auth/logout", status_code=status.HTTP_204_NO_CONTENT)
async def logout(
    body: RefreshRequest,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> None:
    session = await db.scalar(
        select(AuthSession).where(
            AuthSession.refresh_token_hash == hash_refresh_token(body.refresh_token),
            AuthSession.user_id == user.id,
        )
    )
    if session is not None:
        session.revoked = True
        await db.commit()


@router.get("/me/profile", response_model=UserProfileOut)
async def get_profile(user: User = Depends(current_user)) -> UserProfileOut:
    if user.age is None:
        raise HTTPException(status_code=404, detail="Profile has not been completed")
    return _profile_out(user)


@router.put("/me/profile", response_model=UserProfileOut)
async def save_profile(
    body: UserProfileIn,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> UserProfileOut:
    user.first_name = body.first_name.strip()
    user.last_name = body.last_name.strip()
    if not user.first_name and not user.last_name:
        name_parts = body.name.strip().split(maxsplit=1)
        user.first_name = name_parts[0] if name_parts else ""
        user.last_name = name_parts[1] if len(name_parts) > 1 else ""
    user.display_name = " ".join(part for part in (user.first_name, user.last_name) if part) or body.name
    user.city = body.city.strip()
    user.birth_date = body.birth_date
    user.food_country = body.food_country
    user.unit_system = body.unit_system
    user.steps_goal = body.steps_goal
    user.goal = body.goal
    user.goal_rate = body.goal_rate
    user.sex = body.sex
    user.age = body.age
    if body.birth_date is not None:
        today = datetime.now(BUSINESS_TIMEZONE).date()
        user.age = today.year - body.birth_date.year - (
            (today.month, today.day) < (body.birth_date.month, body.birth_date.day)
        )
    user.height_cm = body.height
    user.weight_kg = body.weight
    user.target_weight_kg = body.target_weight
    user.activity = body.activity
    user.diet = body.diet
    user.meals_per_day = body.meals_per_day
    user.exercise = body.exercise
    user.sleep = body.sleep
    user.daily_calories = body.daily_calories
    user.protein_goal_g = body.protein_goal
    user.carbs_goal_g = body.carbs_goal
    user.fat_goal_g = body.fat_goal
    user.photo_url = body.photo_url
    first_weight = await db.scalar(
        select(WeightEntry.id)
        .where(WeightEntry.user_id == user.id)
        .limit(1)
    )
    if first_weight is None:
        db.add(
            WeightEntry(
                user_id=user.id,
                recorded_on=datetime.now(UTC).date(),
                weight_kg=body.weight,
            )
        )
    await db.commit()
    await db.refresh(user)
    return _profile_out(user)


@router.patch("/me/goals", response_model=UserProfileOut)
async def update_nutrition_goals(
    body: NutritionGoalsIn,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> UserProfileOut:
    user.daily_calories = body.daily_calories
    user.protein_goal_g = body.protein_goal
    user.carbs_goal_g = body.carbs_goal
    user.fat_goal_g = body.fat_goal
    await db.commit()
    await db.refresh(user)
    return _profile_out(user)


@router.get("/me/usage")
async def get_usage(
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> dict:
    now = datetime.now(BUSINESS_TIMEZONE)
    usage_date = now.date()
    used = await db.scalar(
        select(FoodAnalysisUsage.count).where(
            FoodAnalysisUsage.user_id == user.id,
            FoodAnalysisUsage.usage_date == usage_date,
        )
    ) or 0
    settings = get_settings()
    subscription = await _pro_entitlement(db, user.id)
    limit = (
        settings.pro_food_analyses_per_day
        if subscription is not None
        else settings.food_analyses_per_day
    )
    next_reset = datetime.combine(
        usage_date + timedelta(days=1), datetime_time.min, BUSINESS_TIMEZONE
    )
    return {
        "analyses_used": used,
        "analyses_limit": limit,
        "analyses_remaining": max(0, limit - used),
        "reset_at": next_reset,
        "plan": "pro" if subscription is not None else "free",
    }


@router.get("/me/subscription")
async def get_subscription(
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> dict:
    settings = get_settings()
    subscription = await _pro_entitlement(db, user.id)
    is_pro = subscription is not None
    return {
        "is_pro": is_pro,
        "status": subscription.status if is_pro else "free",
        "expires_at": subscription.expires_at if is_pro else None,
        "product_id": settings.pro_monthly_product_id,
        "base_plan_id": settings.pro_monthly_base_plan_id,
        "billing_enabled": is_play_billing_configured(settings),
        "billing_account_id": _play_billing_account_id(user.id),
        "target_price_usd_cents": 200,
        "analyses_per_day": (
            settings.pro_food_analyses_per_day
            if is_pro
            else settings.food_analyses_per_day
        ),
        "free_analyses_per_day": settings.food_analyses_per_day,
    }


@router.post("/me/subscription/google-play/verify")
async def verify_google_play_subscription(
    body: GooglePlaySubscriptionVerifyIn,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> dict:
    settings = get_settings()
    if body.product_id != settings.pro_monthly_product_id:
        raise HTTPException(status_code=400, detail="Unknown YakurtLife subscription product")
    if not is_play_billing_configured(settings):
        raise HTTPException(status_code=503, detail="Google Play verification is not configured")

    try:
        verified = await asyncio.to_thread(
            verify_and_acknowledge_subscription,
            body.purchase_token,
            settings=settings,
            expected_product_id=settings.pro_monthly_product_id,
            expected_base_plan_id=settings.pro_monthly_base_plan_id,
            expected_account_id=_play_billing_account_id(user.id),
        )
    except InvalidPlayPurchase as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    except PlayBillingUnavailable as exc:
        logger.warning("Google Play subscription verification is unavailable")
        raise HTTPException(
            status_code=503,
            detail="Subscription verification is temporarily unavailable",
        ) from exc

    token_hash = hashlib.sha256(body.purchase_token.encode("utf-8")).hexdigest()
    token_owner = await db.scalar(
        select(UserSubscription).where(UserSubscription.purchase_token_hash == token_hash)
    )
    if token_owner is not None and token_owner.user_id != user.id:
        raise HTTPException(status_code=409, detail="This purchase is linked to another account")

    subscription = await db.scalar(
        select(UserSubscription).where(
            UserSubscription.user_id == user.id,
            UserSubscription.store == "google_play",
        )
    )
    expires_at = datetime.fromisoformat(verified["expires_at"].replace("Z", "+00:00"))
    if subscription is None:
        subscription = UserSubscription(
            user_id=user.id,
            store="google_play",
            product_id=settings.pro_monthly_product_id,
            purchase_token_hash=token_hash,
            status=verified["status"],
            expires_at=expires_at,
        )
        db.add(subscription)
    else:
        subscription.product_id = settings.pro_monthly_product_id
        subscription.purchase_token_hash = token_hash
        subscription.status = verified["status"]
        subscription.expires_at = expires_at
    await db.commit()
    return {
        "is_pro": True,
        "status": subscription.status,
        "expires_at": subscription.expires_at,
        "analyses_per_day": settings.pro_food_analyses_per_day,
    }


@router.post("/webhooks/google-play", include_in_schema=False)
async def google_play_subscription_notification(
    body: dict,
    authorization: str | None = Header(default=None),
    db: AsyncSession = Depends(get_db),
) -> dict:
    settings = get_settings()
    if (
        not settings.google_play_pubsub_audience
        or not settings.google_play_pubsub_service_account_email
        or not authorization
        or not authorization.lower().startswith("bearer ")
    ):
        raise HTTPException(status_code=401, detail="Invalid notification credentials")
    try:
        valid = await asyncio.to_thread(
            verify_pubsub_push_token,
            authorization.split(" ", 1)[1],
            audience=settings.google_play_pubsub_audience,
            service_account_email=settings.google_play_pubsub_service_account_email,
        )
    except Exception as exc:
        raise HTTPException(status_code=401, detail="Invalid notification credentials") from exc
    if not valid:
        raise HTTPException(status_code=401, detail="Invalid notification credentials")

    message = body.get("message") or {}
    encoded_data = message.get("data")
    if not encoded_data:
        return {"ok": True}
    try:
        notification = json.loads(
            base64.b64decode(encoded_data + "=" * (-len(encoded_data) % 4))
        )
    except (ValueError, TypeError, json.JSONDecodeError) as exc:
        raise HTTPException(status_code=400, detail="Invalid notification payload") from exc
    event = notification.get("subscriptionNotification") or {}
    purchase_token = event.get("purchaseToken")
    if not purchase_token:
        return {"ok": True}

    token_hash = hashlib.sha256(purchase_token.encode("utf-8")).hexdigest()
    subscription = await db.scalar(
        select(UserSubscription).where(UserSubscription.purchase_token_hash == token_hash)
    )
    if subscription is None:
        return {"ok": True}

    try:
        purchase = await asyncio.to_thread(fetch_subscription_purchase, purchase_token, settings)
    except PlayBillingUnavailable as exc:
        logger.warning("Google Play notification lookup is unavailable")
        raise HTTPException(status_code=503, detail="Subscription status lookup failed") from exc
    line_item = next(
        (
            item
            for item in purchase.get("lineItems", [])
            if item.get("productId") == settings.pro_monthly_product_id
            and item.get("offerDetails", {}).get("basePlanId")
            == settings.pro_monthly_base_plan_id
        ),
        None,
    )
    if line_item is None:
        raise HTTPException(status_code=400, detail="Subscription product did not match")
    state = purchase.get("subscriptionState", "")
    status_by_state = {
        "SUBSCRIPTION_STATE_ACTIVE": "active",
        "SUBSCRIPTION_STATE_IN_GRACE_PERIOD": "grace_period",
        "SUBSCRIPTION_STATE_CANCELED": "canceled",
        "SUBSCRIPTION_STATE_ON_HOLD": "on_hold",
        "SUBSCRIPTION_STATE_PAUSED": "paused",
        "SUBSCRIPTION_STATE_EXPIRED": "expired",
        "SUBSCRIPTION_STATE_PENDING": "pending",
        "SUBSCRIPTION_STATE_PENDING_PURCHASE_CANCELED": "expired",
    }
    subscription.status = status_by_state.get(state, "inactive")
    expiry = line_item.get("expiryTime")
    subscription.expires_at = (
        datetime.fromisoformat(expiry.replace("Z", "+00:00")) if expiry else None
    )
    await db.commit()
    return {"ok": True}


@router.get("/me/admin-capabilities")
async def get_admin_capabilities(user: User = Depends(current_user)) -> dict:
    role = user.role
    return {
        "role": role,
        "capabilities": {
            "view_admin": role != "user",
            "view_metrics": role in {"owner", "admin", "analyst"},
            "view_users": role in {"owner", "admin", "support"},
            "manage_users": role in {"owner", "admin"},
            "manage_roles": role == "owner",
            "view_audit": role == "owner",
        },
    }


@router.post("/me/food/analyses/{analysis_id}/feedback")
async def submit_food_analysis_feedback(
    analysis_id: UUID,
    body: FoodAnalysisFeedbackIn,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> dict:
    if body.accurate and body.reason is not None:
        raise HTTPException(status_code=422, detail="Accurate feedback cannot include an error reason")
    if not body.accurate and body.reason is None:
        raise HTTPException(status_code=422, detail="Choose the main issue with this estimate")

    analysis = await db.scalar(
        select(FoodAnalysisRow.id).where(
            FoodAnalysisRow.id == analysis_id,
            FoodAnalysisRow.user_id == user.id,
        )
    )
    if analysis is None:
        raise HTTPException(status_code=404, detail="Analysis result was not found")

    feedback = await db.scalar(
        select(FoodAnalysisFeedback).where(FoodAnalysisFeedback.analysis_id == analysis_id)
    )
    if feedback is None:
        feedback = FoodAnalysisFeedback(
            analysis_id=analysis_id,
            user_id=user.id,
            accurate=body.accurate,
            reason=body.reason,
        )
        db.add(feedback)
    else:
        feedback.accurate = body.accurate
        feedback.reason = body.reason
        feedback.created_at = datetime.now(UTC)
    await db.commit()
    return {"status": "saved"}


@router.get("/admin/metrics/food-analysis-feedback")
async def get_food_analysis_feedback_metrics(
    user: User = Depends(require_admin_roles("owner", "admin", "analyst")),
    db: AsyncSession = Depends(get_db),
) -> dict:
    since = datetime.now(UTC) - timedelta(days=30)
    total = await db.scalar(
        select(func.count(FoodAnalysisFeedback.id)).where(
            FoodAnalysisFeedback.created_at >= since
        )
    ) or 0
    accurate = await db.scalar(
        select(func.count(FoodAnalysisFeedback.id)).where(
            FoodAnalysisFeedback.created_at >= since,
            FoodAnalysisFeedback.accurate.is_(True),
        )
    ) or 0
    reason_rows = await db.execute(
        select(FoodAnalysisFeedback.reason, func.count(FoodAnalysisFeedback.id))
        .where(
            FoodAnalysisFeedback.created_at >= since,
            FoodAnalysisFeedback.accurate.is_(False),
        )
        .group_by(FoodAnalysisFeedback.reason)
    )
    return {
        "period_days": 30,
        "responses": total,
        "accurate_responses": accurate,
        "accuracy_rate_percent": round(accurate / total * 100, 1) if total else None,
        "inaccuracy_reasons": {reason: count for reason, count in reason_rows.all()},
    }


@router.get("/admin/overview")
async def get_admin_overview(
    user: User = Depends(require_admin_roles("owner", "admin", "analyst")),
    db: AsyncSession = Depends(get_db),
) -> dict:
    now = datetime.now(UTC)
    since = now - timedelta(days=30)
    today_vn = now.astimezone(BUSINESS_TIMEZONE).date()
    user_count = await db.scalar(select(func.count(User.id))) or 0
    new_users = await db.scalar(
        select(func.count(User.id)).where(User.created_at >= since)
    ) or 0
    scans_30d = await db.scalar(
        select(func.count(FoodAnalysisRow.id)).where(FoodAnalysisRow.created_at >= since)
    ) or 0
    scans_today = await db.scalar(
        select(func.coalesce(func.sum(FoodAnalysisUsage.count), 0)).where(
            FoodAnalysisUsage.usage_date == today_vn
        )
    ) or 0
    feedback_count = await db.scalar(
        select(func.count(FoodAnalysisFeedback.id)).where(
            FoodAnalysisFeedback.created_at >= since
        )
    ) or 0
    paid_users = await db.scalar(
        select(func.count(UserSubscription.id)).where(
            UserSubscription.status.in_(["active", "grace_period", "canceled"]),
            UserSubscription.expires_at > now,
        )
    ) or 0
    accurate_count = await db.scalar(
        select(func.count(FoodAnalysisFeedback.id)).where(
            FoodAnalysisFeedback.created_at >= since,
            FoodAnalysisFeedback.accurate.is_(True),
        )
    ) or 0
    return {
        "users_total": user_count,
        "users_new_30d": new_users,
        "food_scans_30d": scans_30d,
        "food_scans_today": scans_today,
        "feedback_responses_30d": feedback_count,
        "pro_subscribers": paid_users,
        "pro_conversion_percent": round(paid_users / user_count * 100, 1) if user_count else 0,
        "feedback_accuracy_percent": (
            round(accurate_count / feedback_count * 100, 1) if feedback_count else None
        ),
    }


@router.get("/admin/users")
async def list_admin_users(
    query: str | None = None,
    limit: int = 50,
    offset: int = 0,
    user: User = Depends(require_admin_roles("owner", "admin", "support")),
    db: AsyncSession = Depends(get_db),
) -> dict:
    if limit < 1 or limit > 100 or offset < 0:
        raise HTTPException(status_code=422, detail="Invalid pagination values")
    stmt = select(User)
    count_stmt = select(func.count(User.id))
    if query and query.strip():
        term = f"%{query.strip()[:100]}%"
        condition = User.email.ilike(term) | User.display_name.ilike(term)
        stmt = stmt.where(condition)
        count_stmt = count_stmt.where(condition)
    total = await db.scalar(count_stmt) or 0
    users = (
        await db.scalars(stmt.order_by(User.created_at.desc()).limit(limit).offset(offset))
    ).all()
    return {
        "total": total,
        "users": [
            {
                "id": str(item.id),
                "email": item.email,
                "display_name": item.display_name,
                "role": item.role,
                "is_active": item.is_active,
                "created_at": item.created_at,
            }
            for item in users
        ],
    }


@router.patch("/admin/users/{target_user_id}/role")
async def update_admin_user_role(
    target_user_id: UUID,
    body: AdminUserRoleIn,
    actor: User = Depends(require_admin_roles("owner")),
    db: AsyncSession = Depends(get_db),
) -> dict:
    if target_user_id == actor.id:
        raise HTTPException(status_code=409, detail="You cannot change your own role")
    target = await db.get(User, target_user_id)
    if target is None:
        raise HTTPException(status_code=404, detail="User was not found")
    old_role = target.role
    if old_role == "owner" and body.role != "owner":
        owners = (
            await db.scalars(
                select(User.id).where(User.role == "owner", User.is_active.is_(True)).with_for_update()
            )
        ).all()
        if len(owners) <= 1:
            raise HTTPException(status_code=409, detail="At least one active owner must remain")
    target.role = body.role
    await _record_admin_action(
        db,
        actor.id,
        "user.role_changed",
        target_id=target.id,
        metadata={"old_role": old_role, "new_role": body.role},
    )
    await db.commit()
    return {"id": str(target.id), "role": target.role}


@router.patch("/admin/users/{target_user_id}/status")
async def update_admin_user_status(
    target_user_id: UUID,
    body: AdminUserStatusIn,
    actor: User = Depends(require_admin_roles("owner", "admin")),
    db: AsyncSession = Depends(get_db),
) -> dict:
    if target_user_id == actor.id:
        raise HTTPException(status_code=409, detail="You cannot disable your own account")
    target = await db.get(User, target_user_id)
    if target is None:
        raise HTTPException(status_code=404, detail="User was not found")
    if target.role == "owner" and not body.is_active:
        owners = (
            await db.scalars(
                select(User.id).where(User.role == "owner", User.is_active.is_(True)).with_for_update()
            )
        ).all()
        if len(owners) <= 1:
            raise HTTPException(status_code=409, detail="At least one active owner must remain")
    old_status = target.is_active
    target.is_active = body.is_active
    await _record_admin_action(
        db,
        actor.id,
        "user.status_changed",
        target_id=target.id,
        metadata={"old_is_active": old_status, "new_is_active": body.is_active},
    )
    await db.commit()
    return {"id": str(target.id), "is_active": target.is_active}


@router.get("/admin/audit-events")
async def list_admin_audit_events(
    limit: int = 50,
    offset: int = 0,
    actor: User = Depends(require_admin_roles("owner")),
    db: AsyncSession = Depends(get_db),
) -> dict:
    if limit < 1 or limit > 100 or offset < 0:
        raise HTTPException(status_code=422, detail="Invalid pagination values")
    events = (
        await db.scalars(
            select(AdminAuditEvent)
            .order_by(AdminAuditEvent.created_at.desc())
            .limit(limit)
            .offset(offset)
        )
    ).all()
    return {
        "events": [
            {
                "id": str(event.id),
                "actor_user_id": str(event.actor_user_id) if event.actor_user_id else None,
                "target_user_id": str(event.target_user_id) if event.target_user_id else None,
                "action": event.action,
                "metadata": event.metadata_json,
                "created_at": event.created_at,
            }
            for event in events
        ]
    }


@router.delete("/me/account", status_code=status.HTTP_204_NO_CONTENT)
async def delete_account(
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> Response:
    # The user-owned tables reference users with ON DELETE CASCADE.
    await _delete_user_data(db, user.id)
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.post("/me/reset", status_code=status.HTTP_204_NO_CONTENT)
async def reset_account_data(
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> Response:
    for model in (
        FoodAnalysisFeedback,
        FoodAnalysisRow,
        Meal,
        DailyNutrition,
        WeightEntry,
        FoodAnalysisUsage,
        RewardChestClaim,
        RewardMilestoneClaim,
        RewardShieldUsage,
        RewardActivityDay,
        UserRewardState,
    ):
        await db.execute(delete(model).where(model.user_id == user.id))
    user.display_name = ""
    user.first_name = ""
    user.last_name = ""
    user.city = ""
    user.birth_date = None
    user.food_country = "Vietnamese"
    user.unit_system = "metric"
    user.steps_goal = 10000
    user.goal = "eat_healthier"
    user.goal_rate = "moderate"
    user.sex = "unspecified"
    user.age = None
    user.height_cm = None
    user.weight_kg = None
    user.target_weight_kg = None
    user.activity = "light"
    user.diet = "none"
    user.meals_per_day = 3
    user.exercise = "never"
    user.sleep = "7_8"
    user.daily_calories = 2000
    user.protein_goal_g = 50
    user.carbs_goal_g = 250
    user.fat_goal_g = 65
    user.photo_url = None
    await db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.post("/account-deletion/google", status_code=status.HTTP_204_NO_CONTENT)
async def request_account_deletion(
    body: AccountDeletionRequest,
    db: AsyncSession = Depends(get_db),
) -> Response:
    claims = await asyncio.to_thread(verify_google_id_token, body.id_token)
    user_id = await db.scalar(
        select(AuthIdentity.user_id).where(
            AuthIdentity.provider == "google",
            AuthIdentity.provider_subject == claims["sub"],
        )
    )
    if user_id is None:
        raise HTTPException(status_code=404, detail="No YakurtLife account is linked to this Google account")
    await _delete_user_data(db, user_id)
    return Response(status_code=status.HTTP_204_NO_CONTENT)


async def _delete_user_data(db: AsyncSession, user_id: UUID) -> None:
    # The user-owned tables reference users with ON DELETE CASCADE.
    await db.execute(delete(User).where(User.id == user_id))
    await db.commit()


@router.post("/recipes/from-ingredients")
async def recipes_from_ingredient_photo(
    image: UploadFile = File(...),
    locale: str = Header(default="vi", alias="Accept-Language"),
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> dict:
    jpeg = await normalize_food_image(image)
    settings = get_settings()
    subscription = await _pro_entitlement(db, user.id)
    scan_limit = settings.pro_food_analyses_per_day if subscription is not None else settings.food_analyses_per_day
    usage_date = datetime.now(BUSINESS_TIMEZONE).date()
    reservation = await db.scalar(
        pg_insert(FoodAnalysisUsage)
        .values(user_id=user.id, usage_date=usage_date, count=1)
        .on_conflict_do_update(
            index_elements=[FoodAnalysisUsage.user_id, FoodAnalysisUsage.usage_date],
            set_={"count": FoodAnalysisUsage.count + 1},
            where=FoodAnalysisUsage.count < scan_limit,
        )
        .returning(FoodAnalysisUsage.count)
    )
    await db.commit()
    if reservation is None:
        raise HTTPException(status_code=429, detail="Daily food analysis limit reached. Try again after the daily reset.")

    async def release_reservation() -> None:
        await db.execute(
            update(FoodAnalysisUsage)
            .where(FoodAnalysisUsage.user_id == user.id, FoodAnalysisUsage.usage_date == usage_date, FoodAnalysisUsage.count > 0)
            .values(count=FoodAnalysisUsage.count - 1)
        )
        await db.commit()

    try:
        service = GroqFoodRecognitionService()
        result = await service.generate_recipes_from_ingredients(jpeg, locale)
        if not result.get("recipes"):
            await release_reservation()
            raise HTTPException(status_code=422, detail="Could not identify ingredients in this image. Try a clearer photo.")
        return result
    except HTTPException:
        raise
    except Exception as exc:
        await release_reservation()
        logger.warning("Ingredient recipe generation failed: %s", exc)
        raise HTTPException(status_code=502, detail="Recipe generation is temporarily unavailable") from exc


@router.post("/food/analyze", response_model=FoodAnalysisOut)
async def analyze_food(
    image: UploadFile = File(...),
    locale: str = Header(default="vi", alias="Accept-Language"),
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> FoodAnalysisOut:
    jpeg = await normalize_food_image(image)
    settings = get_settings()
    subscription = await _pro_entitlement(db, user.id)
    analysis_limit = (
        settings.pro_food_analyses_per_day
        if subscription is not None
        else settings.food_analyses_per_day
    )
    usage_date = datetime.now(BUSINESS_TIMEZONE).date()
    reservation = await db.scalar(
        pg_insert(FoodAnalysisUsage)
        .values(user_id=user.id, usage_date=usage_date, count=1)
        .on_conflict_do_update(
            index_elements=[FoodAnalysisUsage.user_id, FoodAnalysisUsage.usage_date],
            set_={"count": FoodAnalysisUsage.count + 1},
            where=FoodAnalysisUsage.count < analysis_limit,
        )
        .returning(FoodAnalysisUsage.count)
    )
    await db.commit()
    if reservation is None:
        raise HTTPException(
            status_code=429,
            detail="Daily food analysis limit reached. Try again after the daily reset.",
        )

    async def release_usage_reservation() -> None:
        await db.execute(
            update(FoodAnalysisUsage)
            .where(
                FoodAnalysisUsage.user_id == user.id,
                FoodAnalysisUsage.usage_date == usage_date,
                FoodAnalysisUsage.count > 0,
            )
            .values(count=FoodAnalysisUsage.count - 1)
        )
        await db.commit()

    started = time.perf_counter()
    try:
        service = get_food_recognition_service()
        result = await service.analyze(jpeg, locale)
    except ValueError as exc:
        await release_usage_reservation()
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    except Exception as exc:
        await release_usage_reservation()
        logger.warning("Food analysis provider request failed: %s", exc)
        raise HTTPException(status_code=502, detail="Food analysis provider is unavailable") from exc

    elapsed_ms = round((time.perf_counter() - started) * 1000)
    row = FoodAnalysisRow(
        user_id=user.id,
        provider=service.provider_name,
        model=service.model_name,
        status="pending_review",
        latency_ms=elapsed_ms,
        result={
            "name": result.name,
            "calories": result.calories,
            "protein": str(result.protein),
            "carbs": str(result.carbs),
            "fat": str(result.fat),
            "serving": result.serving,
            "description": result.description,
        },
    )
    db.add(row)
    await db.commit()
    await db.refresh(row)
    return FoodAnalysisOut(
        analysis_id=row.id,
        name=result.name,
        calories=result.calories,
        protein=result.protein,
        carbs=result.carbs,
        fat=result.fat,
        serving=result.serving,
        description=result.description,
        provider=service.provider_name,
        model=service.model_name,
    )


def _resolve_client_id(
    body_client_id: UUID | None,
    idempotency_key: str | None,
) -> UUID | None:
    if body_client_id is not None:
        return body_client_id
    if idempotency_key is None or not idempotency_key.strip():
        return None
    try:
        return UUID(idempotency_key.strip())
    except ValueError as exc:
        raise HTTPException(
            status_code=422,
            detail="Idempotency-Key header must be a valid UUID",
        ) from exc


async def _meal_payload_by_client_id(
    db: AsyncSession,
    user_id: UUID,
    client_id: UUID,
) -> dict | None:
    existing = await db.scalar(
        select(Meal).where(Meal.user_id == user_id, Meal.client_id == client_id)
    )
    if existing is None:
        return None
    items = (
        await db.scalars(select(MealItem).where(MealItem.meal_id == existing.id))
    ).all()
    return {
        "id": str(existing.id),
        "item_ids": [str(item.id) for item in items],
        "consumed_at": existing.consumed_at.isoformat(),
        "status": existing.status,
    }


@router.post("/me/meals", status_code=status.HTTP_201_CREATED)
async def log_meal(
    body: MealCreate,
    response: Response,
    idempotency_key: str | None = Header(default=None, alias="Idempotency-Key"),
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> dict:
    user_id = user.id
    if any(item.analysis_id not in (None, body.analysis_id) for item in body.items):
        raise HTTPException(status_code=422, detail="Meal items must reference the submitted analysis")
    client_id = _resolve_client_id(body.client_id, idempotency_key)
    if client_id is not None:
        existing_payload = await _meal_payload_by_client_id(db, user_id, client_id)
        if existing_payload is not None:
            response.status_code = status.HTTP_200_OK
            return existing_payload

    analysis = None
    if body.analysis_id:
        analysis = await db.scalar(
            select(FoodAnalysisRow).where(
                FoodAnalysisRow.id == body.analysis_id,
                FoodAnalysisRow.user_id == user_id,
            )
        )
        if analysis is None:
            raise HTTPException(status_code=404, detail="Analysis result was not found")

    meal = Meal(
        user_id=user_id,
        client_id=client_id,
        consumed_at=body.consumed_at,
        nutrition_date=body.nutrition_date,
        meal_type=body.meal_type,
    )
    try:
        db.add(meal)
        await db.flush()
        item_rows = []
        for item in body.items:
            row = MealItem(
                meal_id=meal.id,
                analysis_id=item.analysis_id or body.analysis_id,
                name=item.name,
                serving=item.serving,
                serving_grams=item.serving_grams,
                calories=item.calories,
                protein_g=item.protein,
                carbs_g=item.carbs,
                fat_g=item.fat,
                source="ai" if (item.analysis_id or body.analysis_id) else "manual",
            )
            item_rows.append(row)
            db.add(row)
        if analysis is not None:
            analysis.meal_id = meal.id
            analysis.status = "confirmed"
        reward_state = await _ensure_reward_state(db, user_id)
        meal_timestamp = body.consumed_at.astimezone(BUSINESS_TIMEZONE)
        meal_type = body.meal_type.lower()
        if meal_type == "breakfast":
            period = "morning"
        elif meal_type in {"lunch", "snack"}:
            period = "midday"
        elif meal_type == "dinner":
            period = "evening"
        elif meal_timestamp.hour < 12:
            period = "morning"
        elif meal_timestamp.hour < 18:
            period = "midday"
        else:
            period = "evening"
        await db.execute(
            pg_insert(RewardActivityDay)
            .values(user_id=user_id, activity_date=body.nutrition_date, meal_periods=[])
            .on_conflict_do_nothing(
                index_elements=[RewardActivityDay.user_id, RewardActivityDay.activity_date]
            )
        )
        activity_day = await db.scalar(
            select(RewardActivityDay)
            .where(
                RewardActivityDay.user_id == user_id,
                RewardActivityDay.activity_date == body.nutrition_date,
            )
            .with_for_update()
        )
        if period not in (activity_day.meal_periods or []):
            activity_day.meal_periods = [*(activity_day.meal_periods or []), period]
        active_days, protected_days = await _reward_dates(db, user_id)
        active_days.add(body.nutrition_date)
        await _maybe_protect_missed_day(db, user_id, reward_state, active_days, protected_days)
        await _award_milestones(db, user_id, reward_state, active_days, protected_days)
        await db.flush()
        item_ids = [str(item.id) for item in item_rows]
        await db.commit()
    except IntegrityError:
        await db.rollback()
        if client_id is not None:
            existing_payload = await _meal_payload_by_client_id(db, user_id, client_id)
            if existing_payload is not None:
                response.status_code = status.HTTP_200_OK
                return existing_payload
        raise

    await _refresh_daily_nutrition(db, user_id, body.nutrition_date)
    return {
        "id": str(meal.id),
        "item_ids": item_ids,
        "consumed_at": meal.consumed_at.isoformat(),
        "status": meal.status,
    }


@router.patch("/me/meals/{meal_id}/items/{item_id}")
async def update_meal_item(
    meal_id: UUID,
    item_id: UUID,
    body: MealItemUpdate,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> dict:
    meal = await db.scalar(select(Meal).where(Meal.id == meal_id, Meal.user_id == user.id))
    item = await db.scalar(
        select(MealItem).where(MealItem.id == item_id, MealItem.meal_id == meal_id)
    )
    if meal is None or item is None:
        raise HTTPException(status_code=404, detail="Meal item was not found")
    item.name = body.name
    item.serving = body.serving
    item.serving_grams = body.serving_grams
    item.calories = body.calories
    item.protein_g = body.protein
    item.carbs_g = body.carbs
    item.fat_g = body.fat
    await db.commit()
    await _refresh_daily_nutrition(db, user.id, meal.nutrition_date)
    return {"status": "updated"}


@router.delete(
    "/me/meals/{meal_id}/items/{item_id}", status_code=status.HTTP_204_NO_CONTENT
)
async def delete_meal_item(
    meal_id: UUID,
    item_id: UUID,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> Response:
    meal = await db.scalar(select(Meal).where(Meal.id == meal_id, Meal.user_id == user.id))
    item = await db.scalar(
        select(MealItem).where(MealItem.id == item_id, MealItem.meal_id == meal_id)
    )
    if meal is None or item is None:
        raise HTTPException(status_code=404, detail="Meal item was not found")
    nutrition_date = meal.nutrition_date
    await db.delete(item)
    await db.flush()
    remaining = await db.scalar(select(MealItem.id).where(MealItem.meal_id == meal_id).limit(1))
    if remaining is None:
        await db.delete(meal)
    await db.commit()
    await _refresh_daily_nutrition(db, user.id, nutrition_date)
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.delete("/me/meals/{meal_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_meal(
    meal_id: UUID,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> Response:
    meal = await db.scalar(select(Meal).where(Meal.id == meal_id, Meal.user_id == user.id))
    if meal is None:
        raise HTTPException(status_code=404, detail="Meal was not found")
    nutrition_date = meal.nutrition_date
    await db.delete(meal)
    await db.commit()
    await _refresh_daily_nutrition(db, user.id, nutrition_date)
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.get("/me/meals")
async def meal_history(
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> list[dict]:
    meals = (
        await db.scalars(
            select(Meal)
            .where(Meal.user_id == user.id)
            .order_by(Meal.consumed_at.desc())
        )
    ).all()
    output = []
    for meal in meals:
        items = (
            await db.scalars(select(MealItem).where(MealItem.meal_id == meal.id))
        ).all()
        output.append({
            "id": str(meal.id),
            "timestamp": meal.consumed_at.isoformat(),
            "meal_type": meal.meal_type,
            "items": [{
                "id": str(item.id), "name": item.name, "serving": item.serving,
                "serving_grams": str(item.serving_grams) if item.serving_grams is not None else None,
                "calories": item.calories, "protein": str(item.protein_g),
                "carbs": str(item.carbs_g), "fat": str(item.fat_g),
            } for item in items],
        })
    return output


@router.post("/recipes/translate", response_model=RecipeTranslationOut)
async def translate_recipe(
    body: RecipeTranslationIn,
    _: User = Depends(current_user),
) -> RecipeTranslationOut:
    try:
        translated = await get_food_recognition_service().translate_recipe(body.model_dump())
    except (RuntimeError, ValueError) as exc:
        logger.warning("Recipe translation provider request failed: %s", exc)
        raise HTTPException(status_code=502, detail="Recipe translation is unavailable") from exc
    return RecipeTranslationOut.model_validate(translated)


@router.post("/recipes/translate-titles", response_model=RecipeTitlesTranslationOut)
async def translate_recipe_titles(
    body: RecipeTitlesTranslationIn,
    _: User = Depends(current_user),
) -> RecipeTitlesTranslationOut:
    try:
        translated = await get_food_recognition_service().translate_recipe_titles(
            [item.model_dump() for item in body.recipes], body.language
        )
    except (RuntimeError, ValueError) as exc:
        logger.warning("Recipe title translation provider request failed: %s", exc)
        raise HTTPException(status_code=502, detail="Recipe title translation is unavailable") from exc
    return RecipeTitlesTranslationOut.model_validate({"recipes": translated})


@router.post("/me/weight", response_model=WeightEntryOut, status_code=status.HTTP_201_CREATED)
async def add_weight_entry(
    body: WeightEntryIn,
    response: Response,
    idempotency_key: str | None = Header(default=None, alias="Idempotency-Key"),
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> WeightEntryOut:
    user_id = user.id
    client_id = _resolve_client_id(body.client_id, idempotency_key)
    if client_id is not None:
        existing = await db.scalar(
            select(WeightEntry).where(
                WeightEntry.user_id == user_id,
                WeightEntry.client_id == client_id,
            )
        )
        if existing is not None:
            response.status_code = status.HTTP_200_OK
            return WeightEntryOut(
                id=existing.id,
                recorded_on=existing.recorded_on,
                weight_kg=existing.weight_kg,
                note=existing.note,
            )

    entry = WeightEntry(
        user_id=user_id,
        client_id=client_id,
        recorded_on=body.recorded_on,
        weight_kg=body.weight_kg,
        note=body.note,
    )
    try:
        db.add(entry)
        user.weight_kg = body.weight_kg
        await db.commit()
    except IntegrityError:
        await db.rollback()
        if client_id is not None:
            existing = await db.scalar(
                select(WeightEntry).where(
                    WeightEntry.user_id == user_id,
                    WeightEntry.client_id == client_id,
                )
            )
            if existing is not None:
                response.status_code = status.HTTP_200_OK
                return WeightEntryOut(
                    id=existing.id,
                    recorded_on=existing.recorded_on,
                    weight_kg=existing.weight_kg,
                    note=existing.note,
                )
        raise

    await db.refresh(entry)
    return WeightEntryOut(
        id=entry.id,
        recorded_on=entry.recorded_on,
        weight_kg=entry.weight_kg,
        note=entry.note,
    )


@router.get("/me/weight", response_model=list[WeightEntryOut])
async def list_weight_entries(
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> list[WeightEntryOut]:
    entries = (
        await db.scalars(
            select(WeightEntry)
            .where(WeightEntry.user_id == user.id)
            .order_by(WeightEntry.recorded_on.desc())
        )
    ).all()
    return [
        WeightEntryOut(id=e.id, recorded_on=e.recorded_on, weight_kg=e.weight_kg, note=e.note)
        for e in entries
    ]


@router.get("/me/nutrition/{nutrition_date}", response_model=DailyNutritionOut)
async def get_daily_nutrition(
    nutrition_date: date,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
) -> DailyNutritionOut:
    row = await db.scalar(
        select(DailyNutrition).where(
            DailyNutrition.user_id == user.id,
            DailyNutrition.nutrition_date == nutrition_date,
        )
    )
    if row is None:
        return DailyNutritionOut(
            nutrition_date=nutrition_date,
            calories=0,
            protein_g=0,
            carbs_g=0,
            fat_g=0,
        )
    return DailyNutritionOut(
        nutrition_date=row.nutrition_date,
        calories=row.calories,
        protein_g=row.protein_g,
        carbs_g=row.carbs_g,
        fat_g=row.fat_g,
    )


def _profile_out(user: User) -> UserProfileOut:
    return UserProfileOut(
        uid=user.id,
        name=user.display_name,
        first_name=user.first_name,
        last_name=user.last_name,
        city=user.city,
        birth_date=user.birth_date,
        food_country=user.food_country,
        unit_system=user.unit_system,
        steps_goal=user.steps_goal,
        email=user.email,
        goal=user.goal,
        goal_rate=user.goal_rate,
        sex=user.sex,
        age=user.age,
        height=user.height_cm,
        weight=user.weight_kg,
        target_weight=user.target_weight_kg,
        activity=user.activity,
        diet=user.diet,
        meals_per_day=user.meals_per_day,
        exercise=user.exercise,
        sleep=user.sleep,
        daily_calories=user.daily_calories,
        protein_goal=user.protein_goal_g,
        carbs_goal=user.carbs_goal_g,
        fat_goal=user.fat_goal_g,
        photo_url=user.photo_url,
        created_at=user.created_at,
    )


async def _refresh_daily_nutrition(db: AsyncSession, user_id: UUID, nutrition_date: date) -> None:
    totals = (
        await db.execute(
            select(
                func.coalesce(func.sum(MealItem.calories), 0),
                func.coalesce(func.sum(MealItem.protein_g), 0),
                func.coalesce(func.sum(MealItem.carbs_g), 0),
                func.coalesce(func.sum(MealItem.fat_g), 0),
            )
            .join(Meal, Meal.id == MealItem.meal_id)
            .where(
                Meal.user_id == user_id,
                Meal.nutrition_date == nutrition_date,
            )
        )
    ).one()
    row = await db.scalar(
        select(DailyNutrition).where(
            DailyNutrition.user_id == user_id,
            DailyNutrition.nutrition_date == nutrition_date,
        )
    )
    if row is None:
        row = DailyNutrition(user_id=user_id, nutrition_date=nutrition_date)
        db.add(row)
    row.calories = int(totals[0])
    row.protein_g = totals[1]
    row.carbs_g = totals[2]
    row.fat_g = totals[3]
    row.updated_at = datetime.now(UTC)
    await db.commit()
