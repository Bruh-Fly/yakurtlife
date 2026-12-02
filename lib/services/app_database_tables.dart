import 'package:drift/drift.dart';

class MealRecords extends Table {
  TextColumn get id => text()();
  TextColumn get accountUid => text().withDefault(const Constant('default'))();
  TextColumn get remoteMealId => text().nullable()();
  TextColumn get remoteItemId => text().nullable()();
  TextColumn get name => text()();
  IntColumn get calories => integer()();
  RealColumn get protein => real()();
  RealColumn get carbs => real()();
  RealColumn get fat => real()();
  TextColumn get serving => text()();
  RealColumn get servingGrams => real().nullable()();
  TextColumn get mealType => text().withDefault(const Constant('other'))();
  TextColumn get imagePath => text().nullable()();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class WeightRecords extends Table {
  TextColumn get id => text()();
  TextColumn get accountUid => text().withDefault(const Constant('default'))();
  TextColumn get remoteId => text().nullable()();
  RealColumn get weightKg => real()();

  /// Null for legacy weight records migrated from SharedPreferences without a date.
  /// Legacy records must never have fabricated dates, must not be plotted, and
  /// must not be queued for backend sync.
  DateTimeColumn get recordedOn => dateTime().nullable()();
  BoolColumn get isLegacy => boolean().withDefault(const Constant(false))();
  TextColumn get note => text().nullable()();
  TextColumn get syncStatus =>
      text().withDefault(const Constant('local_only'))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class DailyLifestyleRecords extends Table {
  TextColumn get accountUid => text().withDefault(const Constant('default'))();
  TextColumn get dateKey => text()();
  IntColumn get waterMl => integer().withDefault(const Constant(0))();
  IntColumn get steps => integer().withDefault(const Constant(0))();
  IntColumn get mood => integer().withDefault(const Constant(0))();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {accountUid, dateKey};
}

class ActivityRecords extends Table {
  TextColumn get id => text()();
  TextColumn get accountUid => text().withDefault(const Constant('default'))();
  TextColumn get name => text()();
  IntColumn get minutes => integer()();
  IntColumn get calories => integer()();
  RealColumn get distanceKm => real().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class FastRecords extends Table {
  TextColumn get id => text()();
  TextColumn get accountUid => text().withDefault(const Constant('default'))();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  IntColumn get goalHours => integer().withDefault(const Constant(16))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class FavoriteRecipeRecords extends Table {
  TextColumn get accountUid => text().withDefault(const Constant('default'))();
  TextColumn get recipeId => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {accountUid, recipeId};
}

class ShoppingItemRecords extends Table {
  TextColumn get accountUid => text().withDefault(const Constant('default'))();
  TextColumn get item => text()();
  BoolColumn get checked => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {accountUid, item};
}

class RecipeCacheRecords extends Table {
  TextColumn get cacheKey => text()();
  TextColumn get payloadJson => text()();
  IntColumn get cachedAtMs => integer()();
  IntColumn get expiresAtMs => integer()();
  IntColumn get lastAccessedAtMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => {cacheKey};
}

class RecipeTranslationRecords extends Table {
  TextColumn get recipeId => text()();
  TextColumn get language => text()();
  TextColumn get kind => text()();
  TextColumn get payloadJson => text()();
  IntColumn get updatedAtMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => {recipeId, language, kind};
}

class SyncQueueRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get accountUid => text().withDefault(const Constant('default'))();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()();
  TextColumn get payloadJson => text()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextRetryAt => dateTime().nullable()();
  TextColumn get lastError => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get createdAt => dateTime()();
}
