from datetime import date, datetime
from decimal import Decimal
from typing import Literal
from uuid import UUID

from pydantic import BaseModel, ConfigDict, Field


class GoogleLoginRequest(BaseModel):
    id_token: str = Field(min_length=20)


class AccountDeletionRequest(BaseModel):
    id_token: str = Field(min_length=20, max_length=8192)


class FoodAnalysisFeedbackIn(BaseModel):
    accurate: bool
    reason: Literal["wrong_food", "portion", "nutrition", "other"] | None = None


class AdminUserRoleIn(BaseModel):
    role: Literal["user", "support", "analyst", "admin", "owner"]


class AdminUserStatusIn(BaseModel):
    is_active: bool


class GooglePlaySubscriptionVerifyIn(BaseModel):
    product_id: str = Field(min_length=1, max_length=120)
    purchase_token: str = Field(min_length=20, max_length=4096)


class TokenPair(BaseModel):
    access_token: str
    refresh_token: str
    token_type: str = "bearer"


class RefreshRequest(BaseModel):
    refresh_token: str


class NutritionGoalsIn(BaseModel):
    daily_calories: int = Field(ge=500, le=10000)
    protein_goal: Decimal = Field(ge=0, le=1000)
    carbs_goal: Decimal = Field(ge=0, le=1500)
    fat_goal: Decimal = Field(ge=0, le=1000)


class UserProfileIn(BaseModel):
    name: str = Field(min_length=1, max_length=120)
    first_name: str = Field(default="", max_length=80)
    last_name: str = Field(default="", max_length=80)
    city: str = Field(default="", max_length=120)
    birth_date: date | None = None
    food_country: str = Field(default="Vietnamese", max_length=80)
    unit_system: Literal["metric", "imperial"] = "metric"
    steps_goal: int = Field(default=10000, ge=1000, le=50000)
    goal: str = Field(max_length=32)
    goal_rate: str = Field(default="moderate", max_length=16)
    sex: str = Field(max_length=16)
    age: int = Field(ge=10, le=120)
    height: Decimal = Field(gt=0, le=300)
    weight: Decimal = Field(gt=0, le=700)
    target_weight: Decimal = Field(gt=0, le=700)
    activity: str = Field(max_length=24)
    diet: str = Field(max_length=24)
    meals_per_day: int = Field(ge=1, le=12)
    exercise: str = Field(max_length=24)
    sleep: str = Field(max_length=24)
    daily_calories: int = Field(ge=500, le=10000)
    protein_goal: Decimal = Field(ge=0, le=1000)
    carbs_goal: Decimal = Field(ge=0, le=1500)
    fat_goal: Decimal = Field(ge=0, le=1000)
    photo_url: str | None = None


class UserProfileOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    uid: UUID
    name: str
    first_name: str = ""
    last_name: str = ""
    city: str = ""
    birth_date: date | None = None
    food_country: str = "Vietnamese"
    unit_system: str = "metric"
    steps_goal: int = 10000
    email: str
    goal: str
    goal_rate: str
    sex: str
    age: int | None
    height: Decimal | None
    weight: Decimal | None
    target_weight: Decimal | None
    activity: str
    diet: str
    meals_per_day: int
    exercise: str
    sleep: str
    daily_calories: int
    protein_goal: Decimal
    carbs_goal: Decimal
    fat_goal: Decimal
    photo_url: str | None
    created_at: datetime


class FoodAnalysisOut(BaseModel):
    analysis_id: UUID
    name: str
    calories: int = Field(ge=0, le=10000)
    protein: Decimal = Field(ge=0, le=1000)
    carbs: Decimal = Field(ge=0, le=1500)
    fat: Decimal = Field(ge=0, le=1000)
    serving: str = Field(max_length=200)
    description: str | None = Field(default=None, max_length=1000)
    provider: str
    model: str


class MealItemIn(BaseModel):
    name: str = Field(min_length=1, max_length=200)
    serving: str = Field(max_length=200)
    serving_grams: Decimal | None = Field(default=None, gt=0, le=10000)
    calories: int = Field(ge=0, le=10000)
    protein: Decimal = Field(ge=0, le=1000)
    carbs: Decimal = Field(ge=0, le=1500)
    fat: Decimal = Field(ge=0, le=1000)
    analysis_id: UUID | None = None


class MealCreate(BaseModel):
    consumed_at: datetime
    nutrition_date: date
    meal_type: str = Field(default="other", max_length=24)
    analysis_id: UUID | None = None
    client_id: UUID | None = None
    items: list[MealItemIn] = Field(min_length=1, max_length=50)


class MealItemUpdate(BaseModel):
    name: str = Field(min_length=1, max_length=200)
    serving: str = Field(max_length=200)
    serving_grams: Decimal | None = Field(default=None, gt=0, le=10000)
    calories: int = Field(ge=0, le=10000)
    protein: Decimal = Field(ge=0, le=1000)
    carbs: Decimal = Field(ge=0, le=1500)
    fat: Decimal = Field(ge=0, le=1000)


class RecipeIngredientTranslation(BaseModel):
    name: str = Field(max_length=200)
    measure: str = Field(max_length=100)


class RecipeTranslationIn(BaseModel):
    language: str = Field(min_length=2, max_length=8)
    name: str = Field(min_length=1, max_length=200)
    area: str = Field(max_length=100)
    category: str = Field(max_length=100)
    instructions: str = Field(max_length=6000)
    ingredients: list[RecipeIngredientTranslation] = Field(max_length=20)
    tags: list[str] = Field(max_length=20)


class RecipeTranslationOut(BaseModel):
    name: str
    area: str
    category: str
    instructions: str
    ingredients: list[RecipeIngredientTranslation]
    tags: list[str]


class RecipeTitleTranslationIn(BaseModel):
    id: str = Field(min_length=1, max_length=50)
    name: str = Field(min_length=1, max_length=200)
    category: str = Field(max_length=100)
    area: str = Field(max_length=100)


class RecipeTitlesTranslationIn(BaseModel):
    language: str = Field(min_length=2, max_length=8)
    recipes: list[RecipeTitleTranslationIn] = Field(min_length=1, max_length=30)


class RecipeTitleTranslationOut(BaseModel):
    id: str
    name: str
    category: str
    area: str


class RecipeTitlesTranslationOut(BaseModel):
    recipes: list[RecipeTitleTranslationOut]


class WeightEntryIn(BaseModel):
    recorded_on: date
    weight_kg: Decimal = Field(gt=0, le=700)
    note: str | None = Field(default=None, max_length=1000)
    client_id: UUID | None = None


class WeightEntryOut(BaseModel):
    id: UUID
    recorded_on: date
    weight_kg: Decimal = Field(gt=0, le=700)
    note: str | None = Field(default=None, max_length=1000)


class DailyNutritionOut(BaseModel):
    nutrition_date: date
    calories: int
    protein_g: Decimal
    carbs_g: Decimal
    fat_g: Decimal
