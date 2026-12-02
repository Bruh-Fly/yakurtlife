// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MealRecordsTable extends MealRecords
    with TableInfo<$MealRecordsTable, MealRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _accountUidMeta =
      const VerificationMeta('accountUid');
  @override
  late final GeneratedColumn<String> accountUid = GeneratedColumn<String>(
      'account_uid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('default'));
  static const VerificationMeta _remoteMealIdMeta =
      const VerificationMeta('remoteMealId');
  @override
  late final GeneratedColumn<String> remoteMealId = GeneratedColumn<String>(
      'remote_meal_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _remoteItemIdMeta =
      const VerificationMeta('remoteItemId');
  @override
  late final GeneratedColumn<String> remoteItemId = GeneratedColumn<String>(
      'remote_item_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _caloriesMeta =
      const VerificationMeta('calories');
  @override
  late final GeneratedColumn<int> calories = GeneratedColumn<int>(
      'calories', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _proteinMeta =
      const VerificationMeta('protein');
  @override
  late final GeneratedColumn<double> protein = GeneratedColumn<double>(
      'protein', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _carbsMeta = const VerificationMeta('carbs');
  @override
  late final GeneratedColumn<double> carbs = GeneratedColumn<double>(
      'carbs', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  @override
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
      'fat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _servingMeta =
      const VerificationMeta('serving');
  @override
  late final GeneratedColumn<String> serving = GeneratedColumn<String>(
      'serving', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _servingGramsMeta =
      const VerificationMeta('servingGrams');
  @override
  late final GeneratedColumn<double> servingGrams = GeneratedColumn<double>(
      'serving_grams', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _mealTypeMeta =
      const VerificationMeta('mealType');
  @override
  late final GeneratedColumn<String> mealType = GeneratedColumn<String>(
      'meal_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('other'));
  static const VerificationMeta _imagePathMeta =
      const VerificationMeta('imagePath');
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
      'image_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        accountUid,
        remoteMealId,
        remoteItemId,
        name,
        calories,
        protein,
        carbs,
        fat,
        serving,
        servingGrams,
        mealType,
        imagePath,
        timestamp,
        syncStatus,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_records';
  @override
  VerificationContext validateIntegrity(Insertable<MealRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('account_uid')) {
      context.handle(
          _accountUidMeta,
          accountUid.isAcceptableOrUnknown(
              data['account_uid']!, _accountUidMeta));
    }
    if (data.containsKey('remote_meal_id')) {
      context.handle(
          _remoteMealIdMeta,
          remoteMealId.isAcceptableOrUnknown(
              data['remote_meal_id']!, _remoteMealIdMeta));
    }
    if (data.containsKey('remote_item_id')) {
      context.handle(
          _remoteItemIdMeta,
          remoteItemId.isAcceptableOrUnknown(
              data['remote_item_id']!, _remoteItemIdMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('calories')) {
      context.handle(_caloriesMeta,
          calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta));
    } else if (isInserting) {
      context.missing(_caloriesMeta);
    }
    if (data.containsKey('protein')) {
      context.handle(_proteinMeta,
          protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta));
    } else if (isInserting) {
      context.missing(_proteinMeta);
    }
    if (data.containsKey('carbs')) {
      context.handle(
          _carbsMeta, carbs.isAcceptableOrUnknown(data['carbs']!, _carbsMeta));
    } else if (isInserting) {
      context.missing(_carbsMeta);
    }
    if (data.containsKey('fat')) {
      context.handle(
          _fatMeta, fat.isAcceptableOrUnknown(data['fat']!, _fatMeta));
    } else if (isInserting) {
      context.missing(_fatMeta);
    }
    if (data.containsKey('serving')) {
      context.handle(_servingMeta,
          serving.isAcceptableOrUnknown(data['serving']!, _servingMeta));
    } else if (isInserting) {
      context.missing(_servingMeta);
    }
    if (data.containsKey('serving_grams')) {
      context.handle(
          _servingGramsMeta,
          servingGrams.isAcceptableOrUnknown(
              data['serving_grams']!, _servingGramsMeta));
    }
    if (data.containsKey('meal_type')) {
      context.handle(_mealTypeMeta,
          mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta));
    }
    if (data.containsKey('image_path')) {
      context.handle(_imagePathMeta,
          imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      accountUid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_uid'])!,
      remoteMealId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_meal_id']),
      remoteItemId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_item_id']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      calories: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}calories'])!,
      protein: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}protein'])!,
      carbs: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}carbs'])!,
      fat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}fat'])!,
      serving: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}serving'])!,
      servingGrams: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}serving_grams']),
      mealType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}meal_type'])!,
      imagePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_path']),
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $MealRecordsTable createAlias(String alias) {
    return $MealRecordsTable(attachedDatabase, alias);
  }
}

class MealRecord extends DataClass implements Insertable<MealRecord> {
  final String id;
  final String accountUid;
  final String? remoteMealId;
  final String? remoteItemId;
  final String name;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final String serving;
  final double? servingGrams;
  final String mealType;
  final String? imagePath;
  final DateTime timestamp;
  final String syncStatus;
  final DateTime updatedAt;
  const MealRecord(
      {required this.id,
      required this.accountUid,
      this.remoteMealId,
      this.remoteItemId,
      required this.name,
      required this.calories,
      required this.protein,
      required this.carbs,
      required this.fat,
      required this.serving,
      this.servingGrams,
      required this.mealType,
      this.imagePath,
      required this.timestamp,
      required this.syncStatus,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['account_uid'] = Variable<String>(accountUid);
    if (!nullToAbsent || remoteMealId != null) {
      map['remote_meal_id'] = Variable<String>(remoteMealId);
    }
    if (!nullToAbsent || remoteItemId != null) {
      map['remote_item_id'] = Variable<String>(remoteItemId);
    }
    map['name'] = Variable<String>(name);
    map['calories'] = Variable<int>(calories);
    map['protein'] = Variable<double>(protein);
    map['carbs'] = Variable<double>(carbs);
    map['fat'] = Variable<double>(fat);
    map['serving'] = Variable<String>(serving);
    if (!nullToAbsent || servingGrams != null) {
      map['serving_grams'] = Variable<double>(servingGrams);
    }
    map['meal_type'] = Variable<String>(mealType);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['sync_status'] = Variable<String>(syncStatus);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MealRecordsCompanion toCompanion(bool nullToAbsent) {
    return MealRecordsCompanion(
      id: Value(id),
      accountUid: Value(accountUid),
      remoteMealId: remoteMealId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteMealId),
      remoteItemId: remoteItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteItemId),
      name: Value(name),
      calories: Value(calories),
      protein: Value(protein),
      carbs: Value(carbs),
      fat: Value(fat),
      serving: Value(serving),
      servingGrams: servingGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(servingGrams),
      mealType: Value(mealType),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      timestamp: Value(timestamp),
      syncStatus: Value(syncStatus),
      updatedAt: Value(updatedAt),
    );
  }

  factory MealRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealRecord(
      id: serializer.fromJson<String>(json['id']),
      accountUid: serializer.fromJson<String>(json['accountUid']),
      remoteMealId: serializer.fromJson<String?>(json['remoteMealId']),
      remoteItemId: serializer.fromJson<String?>(json['remoteItemId']),
      name: serializer.fromJson<String>(json['name']),
      calories: serializer.fromJson<int>(json['calories']),
      protein: serializer.fromJson<double>(json['protein']),
      carbs: serializer.fromJson<double>(json['carbs']),
      fat: serializer.fromJson<double>(json['fat']),
      serving: serializer.fromJson<String>(json['serving']),
      servingGrams: serializer.fromJson<double?>(json['servingGrams']),
      mealType: serializer.fromJson<String>(json['mealType']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'accountUid': serializer.toJson<String>(accountUid),
      'remoteMealId': serializer.toJson<String?>(remoteMealId),
      'remoteItemId': serializer.toJson<String?>(remoteItemId),
      'name': serializer.toJson<String>(name),
      'calories': serializer.toJson<int>(calories),
      'protein': serializer.toJson<double>(protein),
      'carbs': serializer.toJson<double>(carbs),
      'fat': serializer.toJson<double>(fat),
      'serving': serializer.toJson<String>(serving),
      'servingGrams': serializer.toJson<double?>(servingGrams),
      'mealType': serializer.toJson<String>(mealType),
      'imagePath': serializer.toJson<String?>(imagePath),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MealRecord copyWith(
          {String? id,
          String? accountUid,
          Value<String?> remoteMealId = const Value.absent(),
          Value<String?> remoteItemId = const Value.absent(),
          String? name,
          int? calories,
          double? protein,
          double? carbs,
          double? fat,
          String? serving,
          Value<double?> servingGrams = const Value.absent(),
          String? mealType,
          Value<String?> imagePath = const Value.absent(),
          DateTime? timestamp,
          String? syncStatus,
          DateTime? updatedAt}) =>
      MealRecord(
        id: id ?? this.id,
        accountUid: accountUid ?? this.accountUid,
        remoteMealId:
            remoteMealId.present ? remoteMealId.value : this.remoteMealId,
        remoteItemId:
            remoteItemId.present ? remoteItemId.value : this.remoteItemId,
        name: name ?? this.name,
        calories: calories ?? this.calories,
        protein: protein ?? this.protein,
        carbs: carbs ?? this.carbs,
        fat: fat ?? this.fat,
        serving: serving ?? this.serving,
        servingGrams:
            servingGrams.present ? servingGrams.value : this.servingGrams,
        mealType: mealType ?? this.mealType,
        imagePath: imagePath.present ? imagePath.value : this.imagePath,
        timestamp: timestamp ?? this.timestamp,
        syncStatus: syncStatus ?? this.syncStatus,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  MealRecord copyWithCompanion(MealRecordsCompanion data) {
    return MealRecord(
      id: data.id.present ? data.id.value : this.id,
      accountUid:
          data.accountUid.present ? data.accountUid.value : this.accountUid,
      remoteMealId: data.remoteMealId.present
          ? data.remoteMealId.value
          : this.remoteMealId,
      remoteItemId: data.remoteItemId.present
          ? data.remoteItemId.value
          : this.remoteItemId,
      name: data.name.present ? data.name.value : this.name,
      calories: data.calories.present ? data.calories.value : this.calories,
      protein: data.protein.present ? data.protein.value : this.protein,
      carbs: data.carbs.present ? data.carbs.value : this.carbs,
      fat: data.fat.present ? data.fat.value : this.fat,
      serving: data.serving.present ? data.serving.value : this.serving,
      servingGrams: data.servingGrams.present
          ? data.servingGrams.value
          : this.servingGrams,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealRecord(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('remoteMealId: $remoteMealId, ')
          ..write('remoteItemId: $remoteItemId, ')
          ..write('name: $name, ')
          ..write('calories: $calories, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('fat: $fat, ')
          ..write('serving: $serving, ')
          ..write('servingGrams: $servingGrams, ')
          ..write('mealType: $mealType, ')
          ..write('imagePath: $imagePath, ')
          ..write('timestamp: $timestamp, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      accountUid,
      remoteMealId,
      remoteItemId,
      name,
      calories,
      protein,
      carbs,
      fat,
      serving,
      servingGrams,
      mealType,
      imagePath,
      timestamp,
      syncStatus,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealRecord &&
          other.id == this.id &&
          other.accountUid == this.accountUid &&
          other.remoteMealId == this.remoteMealId &&
          other.remoteItemId == this.remoteItemId &&
          other.name == this.name &&
          other.calories == this.calories &&
          other.protein == this.protein &&
          other.carbs == this.carbs &&
          other.fat == this.fat &&
          other.serving == this.serving &&
          other.servingGrams == this.servingGrams &&
          other.mealType == this.mealType &&
          other.imagePath == this.imagePath &&
          other.timestamp == this.timestamp &&
          other.syncStatus == this.syncStatus &&
          other.updatedAt == this.updatedAt);
}

class MealRecordsCompanion extends UpdateCompanion<MealRecord> {
  final Value<String> id;
  final Value<String> accountUid;
  final Value<String?> remoteMealId;
  final Value<String?> remoteItemId;
  final Value<String> name;
  final Value<int> calories;
  final Value<double> protein;
  final Value<double> carbs;
  final Value<double> fat;
  final Value<String> serving;
  final Value<double?> servingGrams;
  final Value<String> mealType;
  final Value<String?> imagePath;
  final Value<DateTime> timestamp;
  final Value<String> syncStatus;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MealRecordsCompanion({
    this.id = const Value.absent(),
    this.accountUid = const Value.absent(),
    this.remoteMealId = const Value.absent(),
    this.remoteItemId = const Value.absent(),
    this.name = const Value.absent(),
    this.calories = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.fat = const Value.absent(),
    this.serving = const Value.absent(),
    this.servingGrams = const Value.absent(),
    this.mealType = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealRecordsCompanion.insert({
    required String id,
    this.accountUid = const Value.absent(),
    this.remoteMealId = const Value.absent(),
    this.remoteItemId = const Value.absent(),
    required String name,
    required int calories,
    required double protein,
    required double carbs,
    required double fat,
    required String serving,
    this.servingGrams = const Value.absent(),
    this.mealType = const Value.absent(),
    this.imagePath = const Value.absent(),
    required DateTime timestamp,
    this.syncStatus = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        calories = Value(calories),
        protein = Value(protein),
        carbs = Value(carbs),
        fat = Value(fat),
        serving = Value(serving),
        timestamp = Value(timestamp),
        updatedAt = Value(updatedAt);
  static Insertable<MealRecord> custom({
    Expression<String>? id,
    Expression<String>? accountUid,
    Expression<String>? remoteMealId,
    Expression<String>? remoteItemId,
    Expression<String>? name,
    Expression<int>? calories,
    Expression<double>? protein,
    Expression<double>? carbs,
    Expression<double>? fat,
    Expression<String>? serving,
    Expression<double>? servingGrams,
    Expression<String>? mealType,
    Expression<String>? imagePath,
    Expression<DateTime>? timestamp,
    Expression<String>? syncStatus,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountUid != null) 'account_uid': accountUid,
      if (remoteMealId != null) 'remote_meal_id': remoteMealId,
      if (remoteItemId != null) 'remote_item_id': remoteItemId,
      if (name != null) 'name': name,
      if (calories != null) 'calories': calories,
      if (protein != null) 'protein': protein,
      if (carbs != null) 'carbs': carbs,
      if (fat != null) 'fat': fat,
      if (serving != null) 'serving': serving,
      if (servingGrams != null) 'serving_grams': servingGrams,
      if (mealType != null) 'meal_type': mealType,
      if (imagePath != null) 'image_path': imagePath,
      if (timestamp != null) 'timestamp': timestamp,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealRecordsCompanion copyWith(
      {Value<String>? id,
      Value<String>? accountUid,
      Value<String?>? remoteMealId,
      Value<String?>? remoteItemId,
      Value<String>? name,
      Value<int>? calories,
      Value<double>? protein,
      Value<double>? carbs,
      Value<double>? fat,
      Value<String>? serving,
      Value<double?>? servingGrams,
      Value<String>? mealType,
      Value<String?>? imagePath,
      Value<DateTime>? timestamp,
      Value<String>? syncStatus,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return MealRecordsCompanion(
      id: id ?? this.id,
      accountUid: accountUid ?? this.accountUid,
      remoteMealId: remoteMealId ?? this.remoteMealId,
      remoteItemId: remoteItemId ?? this.remoteItemId,
      name: name ?? this.name,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      serving: serving ?? this.serving,
      servingGrams: servingGrams ?? this.servingGrams,
      mealType: mealType ?? this.mealType,
      imagePath: imagePath ?? this.imagePath,
      timestamp: timestamp ?? this.timestamp,
      syncStatus: syncStatus ?? this.syncStatus,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (accountUid.present) {
      map['account_uid'] = Variable<String>(accountUid.value);
    }
    if (remoteMealId.present) {
      map['remote_meal_id'] = Variable<String>(remoteMealId.value);
    }
    if (remoteItemId.present) {
      map['remote_item_id'] = Variable<String>(remoteItemId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (calories.present) {
      map['calories'] = Variable<int>(calories.value);
    }
    if (protein.present) {
      map['protein'] = Variable<double>(protein.value);
    }
    if (carbs.present) {
      map['carbs'] = Variable<double>(carbs.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    if (serving.present) {
      map['serving'] = Variable<String>(serving.value);
    }
    if (servingGrams.present) {
      map['serving_grams'] = Variable<double>(servingGrams.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealRecordsCompanion(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('remoteMealId: $remoteMealId, ')
          ..write('remoteItemId: $remoteItemId, ')
          ..write('name: $name, ')
          ..write('calories: $calories, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('fat: $fat, ')
          ..write('serving: $serving, ')
          ..write('servingGrams: $servingGrams, ')
          ..write('mealType: $mealType, ')
          ..write('imagePath: $imagePath, ')
          ..write('timestamp: $timestamp, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeightRecordsTable extends WeightRecords
    with TableInfo<$WeightRecordsTable, WeightRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeightRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _accountUidMeta =
      const VerificationMeta('accountUid');
  @override
  late final GeneratedColumn<String> accountUid = GeneratedColumn<String>(
      'account_uid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('default'));
  static const VerificationMeta _remoteIdMeta =
      const VerificationMeta('remoteId');
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
      'remote_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _weightKgMeta =
      const VerificationMeta('weightKg');
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
      'weight_kg', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _recordedOnMeta =
      const VerificationMeta('recordedOn');
  @override
  late final GeneratedColumn<DateTime> recordedOn = GeneratedColumn<DateTime>(
      'recorded_on', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _isLegacyMeta =
      const VerificationMeta('isLegacy');
  @override
  late final GeneratedColumn<bool> isLegacy = GeneratedColumn<bool>(
      'is_legacy', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_legacy" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        accountUid,
        remoteId,
        weightKg,
        recordedOn,
        isLegacy,
        note,
        syncStatus,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weight_records';
  @override
  VerificationContext validateIntegrity(Insertable<WeightRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('account_uid')) {
      context.handle(
          _accountUidMeta,
          accountUid.isAcceptableOrUnknown(
              data['account_uid']!, _accountUidMeta));
    }
    if (data.containsKey('remote_id')) {
      context.handle(_remoteIdMeta,
          remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta));
    }
    if (data.containsKey('weight_kg')) {
      context.handle(_weightKgMeta,
          weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta));
    } else if (isInserting) {
      context.missing(_weightKgMeta);
    }
    if (data.containsKey('recorded_on')) {
      context.handle(
          _recordedOnMeta,
          recordedOn.isAcceptableOrUnknown(
              data['recorded_on']!, _recordedOnMeta));
    }
    if (data.containsKey('is_legacy')) {
      context.handle(_isLegacyMeta,
          isLegacy.isAcceptableOrUnknown(data['is_legacy']!, _isLegacyMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeightRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeightRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      accountUid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_uid'])!,
      remoteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_id']),
      weightKg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight_kg'])!,
      recordedOn: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_on']),
      isLegacy: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_legacy'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $WeightRecordsTable createAlias(String alias) {
    return $WeightRecordsTable(attachedDatabase, alias);
  }
}

class WeightRecord extends DataClass implements Insertable<WeightRecord> {
  final String id;
  final String accountUid;
  final String? remoteId;
  final double weightKg;

  /// Null for legacy weight records migrated from SharedPreferences without a date.
  /// Legacy records must never have fabricated dates, must not be plotted, and
  /// must not be queued for backend sync.
  final DateTime? recordedOn;
  final bool isLegacy;
  final String? note;
  final String syncStatus;
  final DateTime createdAt;
  const WeightRecord(
      {required this.id,
      required this.accountUid,
      this.remoteId,
      required this.weightKg,
      this.recordedOn,
      required this.isLegacy,
      this.note,
      required this.syncStatus,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['account_uid'] = Variable<String>(accountUid);
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    map['weight_kg'] = Variable<double>(weightKg);
    if (!nullToAbsent || recordedOn != null) {
      map['recorded_on'] = Variable<DateTime>(recordedOn);
    }
    map['is_legacy'] = Variable<bool>(isLegacy);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  WeightRecordsCompanion toCompanion(bool nullToAbsent) {
    return WeightRecordsCompanion(
      id: Value(id),
      accountUid: Value(accountUid),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      weightKg: Value(weightKg),
      recordedOn: recordedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedOn),
      isLegacy: Value(isLegacy),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
    );
  }

  factory WeightRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeightRecord(
      id: serializer.fromJson<String>(json['id']),
      accountUid: serializer.fromJson<String>(json['accountUid']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      recordedOn: serializer.fromJson<DateTime?>(json['recordedOn']),
      isLegacy: serializer.fromJson<bool>(json['isLegacy']),
      note: serializer.fromJson<String?>(json['note']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'accountUid': serializer.toJson<String>(accountUid),
      'remoteId': serializer.toJson<String?>(remoteId),
      'weightKg': serializer.toJson<double>(weightKg),
      'recordedOn': serializer.toJson<DateTime?>(recordedOn),
      'isLegacy': serializer.toJson<bool>(isLegacy),
      'note': serializer.toJson<String?>(note),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  WeightRecord copyWith(
          {String? id,
          String? accountUid,
          Value<String?> remoteId = const Value.absent(),
          double? weightKg,
          Value<DateTime?> recordedOn = const Value.absent(),
          bool? isLegacy,
          Value<String?> note = const Value.absent(),
          String? syncStatus,
          DateTime? createdAt}) =>
      WeightRecord(
        id: id ?? this.id,
        accountUid: accountUid ?? this.accountUid,
        remoteId: remoteId.present ? remoteId.value : this.remoteId,
        weightKg: weightKg ?? this.weightKg,
        recordedOn: recordedOn.present ? recordedOn.value : this.recordedOn,
        isLegacy: isLegacy ?? this.isLegacy,
        note: note.present ? note.value : this.note,
        syncStatus: syncStatus ?? this.syncStatus,
        createdAt: createdAt ?? this.createdAt,
      );
  WeightRecord copyWithCompanion(WeightRecordsCompanion data) {
    return WeightRecord(
      id: data.id.present ? data.id.value : this.id,
      accountUid:
          data.accountUid.present ? data.accountUid.value : this.accountUid,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      recordedOn:
          data.recordedOn.present ? data.recordedOn.value : this.recordedOn,
      isLegacy: data.isLegacy.present ? data.isLegacy.value : this.isLegacy,
      note: data.note.present ? data.note.value : this.note,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeightRecord(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('remoteId: $remoteId, ')
          ..write('weightKg: $weightKg, ')
          ..write('recordedOn: $recordedOn, ')
          ..write('isLegacy: $isLegacy, ')
          ..write('note: $note, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, accountUid, remoteId, weightKg,
      recordedOn, isLegacy, note, syncStatus, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeightRecord &&
          other.id == this.id &&
          other.accountUid == this.accountUid &&
          other.remoteId == this.remoteId &&
          other.weightKg == this.weightKg &&
          other.recordedOn == this.recordedOn &&
          other.isLegacy == this.isLegacy &&
          other.note == this.note &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt);
}

class WeightRecordsCompanion extends UpdateCompanion<WeightRecord> {
  final Value<String> id;
  final Value<String> accountUid;
  final Value<String?> remoteId;
  final Value<double> weightKg;
  final Value<DateTime?> recordedOn;
  final Value<bool> isLegacy;
  final Value<String?> note;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const WeightRecordsCompanion({
    this.id = const Value.absent(),
    this.accountUid = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.recordedOn = const Value.absent(),
    this.isLegacy = const Value.absent(),
    this.note = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeightRecordsCompanion.insert({
    required String id,
    this.accountUid = const Value.absent(),
    this.remoteId = const Value.absent(),
    required double weightKg,
    this.recordedOn = const Value.absent(),
    this.isLegacy = const Value.absent(),
    this.note = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        weightKg = Value(weightKg),
        createdAt = Value(createdAt);
  static Insertable<WeightRecord> custom({
    Expression<String>? id,
    Expression<String>? accountUid,
    Expression<String>? remoteId,
    Expression<double>? weightKg,
    Expression<DateTime>? recordedOn,
    Expression<bool>? isLegacy,
    Expression<String>? note,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountUid != null) 'account_uid': accountUid,
      if (remoteId != null) 'remote_id': remoteId,
      if (weightKg != null) 'weight_kg': weightKg,
      if (recordedOn != null) 'recorded_on': recordedOn,
      if (isLegacy != null) 'is_legacy': isLegacy,
      if (note != null) 'note': note,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeightRecordsCompanion copyWith(
      {Value<String>? id,
      Value<String>? accountUid,
      Value<String?>? remoteId,
      Value<double>? weightKg,
      Value<DateTime?>? recordedOn,
      Value<bool>? isLegacy,
      Value<String?>? note,
      Value<String>? syncStatus,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return WeightRecordsCompanion(
      id: id ?? this.id,
      accountUid: accountUid ?? this.accountUid,
      remoteId: remoteId ?? this.remoteId,
      weightKg: weightKg ?? this.weightKg,
      recordedOn: recordedOn ?? this.recordedOn,
      isLegacy: isLegacy ?? this.isLegacy,
      note: note ?? this.note,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (accountUid.present) {
      map['account_uid'] = Variable<String>(accountUid.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (recordedOn.present) {
      map['recorded_on'] = Variable<DateTime>(recordedOn.value);
    }
    if (isLegacy.present) {
      map['is_legacy'] = Variable<bool>(isLegacy.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeightRecordsCompanion(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('remoteId: $remoteId, ')
          ..write('weightKg: $weightKg, ')
          ..write('recordedOn: $recordedOn, ')
          ..write('isLegacy: $isLegacy, ')
          ..write('note: $note, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyLifestyleRecordsTable extends DailyLifestyleRecords
    with TableInfo<$DailyLifestyleRecordsTable, DailyLifestyleRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyLifestyleRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountUidMeta =
      const VerificationMeta('accountUid');
  @override
  late final GeneratedColumn<String> accountUid = GeneratedColumn<String>(
      'account_uid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('default'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _waterMlMeta =
      const VerificationMeta('waterMl');
  @override
  late final GeneratedColumn<int> waterMl = GeneratedColumn<int>(
      'water_ml', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
      'steps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<int> mood = GeneratedColumn<int>(
      'mood', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [accountUid, dateKey, waterMl, steps, mood, note, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_lifestyle_records';
  @override
  VerificationContext validateIntegrity(
      Insertable<DailyLifestyleRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_uid')) {
      context.handle(
          _accountUidMeta,
          accountUid.isAcceptableOrUnknown(
              data['account_uid']!, _accountUidMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('water_ml')) {
      context.handle(_waterMlMeta,
          waterMl.isAcceptableOrUnknown(data['water_ml']!, _waterMlMeta));
    }
    if (data.containsKey('steps')) {
      context.handle(
          _stepsMeta, steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta));
    }
    if (data.containsKey('mood')) {
      context.handle(
          _moodMeta, mood.isAcceptableOrUnknown(data['mood']!, _moodMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountUid, dateKey};
  @override
  DailyLifestyleRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyLifestyleRecord(
      accountUid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_uid'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      waterMl: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}water_ml'])!,
      steps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}steps'])!,
      mood: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}mood'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $DailyLifestyleRecordsTable createAlias(String alias) {
    return $DailyLifestyleRecordsTable(attachedDatabase, alias);
  }
}

class DailyLifestyleRecord extends DataClass
    implements Insertable<DailyLifestyleRecord> {
  final String accountUid;
  final String dateKey;
  final int waterMl;
  final int steps;
  final int mood;
  final String note;
  final DateTime updatedAt;
  const DailyLifestyleRecord(
      {required this.accountUid,
      required this.dateKey,
      required this.waterMl,
      required this.steps,
      required this.mood,
      required this.note,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_uid'] = Variable<String>(accountUid);
    map['date_key'] = Variable<String>(dateKey);
    map['water_ml'] = Variable<int>(waterMl);
    map['steps'] = Variable<int>(steps);
    map['mood'] = Variable<int>(mood);
    map['note'] = Variable<String>(note);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DailyLifestyleRecordsCompanion toCompanion(bool nullToAbsent) {
    return DailyLifestyleRecordsCompanion(
      accountUid: Value(accountUid),
      dateKey: Value(dateKey),
      waterMl: Value(waterMl),
      steps: Value(steps),
      mood: Value(mood),
      note: Value(note),
      updatedAt: Value(updatedAt),
    );
  }

  factory DailyLifestyleRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyLifestyleRecord(
      accountUid: serializer.fromJson<String>(json['accountUid']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      waterMl: serializer.fromJson<int>(json['waterMl']),
      steps: serializer.fromJson<int>(json['steps']),
      mood: serializer.fromJson<int>(json['mood']),
      note: serializer.fromJson<String>(json['note']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountUid': serializer.toJson<String>(accountUid),
      'dateKey': serializer.toJson<String>(dateKey),
      'waterMl': serializer.toJson<int>(waterMl),
      'steps': serializer.toJson<int>(steps),
      'mood': serializer.toJson<int>(mood),
      'note': serializer.toJson<String>(note),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DailyLifestyleRecord copyWith(
          {String? accountUid,
          String? dateKey,
          int? waterMl,
          int? steps,
          int? mood,
          String? note,
          DateTime? updatedAt}) =>
      DailyLifestyleRecord(
        accountUid: accountUid ?? this.accountUid,
        dateKey: dateKey ?? this.dateKey,
        waterMl: waterMl ?? this.waterMl,
        steps: steps ?? this.steps,
        mood: mood ?? this.mood,
        note: note ?? this.note,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  DailyLifestyleRecord copyWithCompanion(DailyLifestyleRecordsCompanion data) {
    return DailyLifestyleRecord(
      accountUid:
          data.accountUid.present ? data.accountUid.value : this.accountUid,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      waterMl: data.waterMl.present ? data.waterMl.value : this.waterMl,
      steps: data.steps.present ? data.steps.value : this.steps,
      mood: data.mood.present ? data.mood.value : this.mood,
      note: data.note.present ? data.note.value : this.note,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyLifestyleRecord(')
          ..write('accountUid: $accountUid, ')
          ..write('dateKey: $dateKey, ')
          ..write('waterMl: $waterMl, ')
          ..write('steps: $steps, ')
          ..write('mood: $mood, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountUid, dateKey, waterMl, steps, mood, note, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyLifestyleRecord &&
          other.accountUid == this.accountUid &&
          other.dateKey == this.dateKey &&
          other.waterMl == this.waterMl &&
          other.steps == this.steps &&
          other.mood == this.mood &&
          other.note == this.note &&
          other.updatedAt == this.updatedAt);
}

class DailyLifestyleRecordsCompanion
    extends UpdateCompanion<DailyLifestyleRecord> {
  final Value<String> accountUid;
  final Value<String> dateKey;
  final Value<int> waterMl;
  final Value<int> steps;
  final Value<int> mood;
  final Value<String> note;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DailyLifestyleRecordsCompanion({
    this.accountUid = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.waterMl = const Value.absent(),
    this.steps = const Value.absent(),
    this.mood = const Value.absent(),
    this.note = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyLifestyleRecordsCompanion.insert({
    this.accountUid = const Value.absent(),
    required String dateKey,
    this.waterMl = const Value.absent(),
    this.steps = const Value.absent(),
    this.mood = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : dateKey = Value(dateKey),
        updatedAt = Value(updatedAt);
  static Insertable<DailyLifestyleRecord> custom({
    Expression<String>? accountUid,
    Expression<String>? dateKey,
    Expression<int>? waterMl,
    Expression<int>? steps,
    Expression<int>? mood,
    Expression<String>? note,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountUid != null) 'account_uid': accountUid,
      if (dateKey != null) 'date_key': dateKey,
      if (waterMl != null) 'water_ml': waterMl,
      if (steps != null) 'steps': steps,
      if (mood != null) 'mood': mood,
      if (note != null) 'note': note,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyLifestyleRecordsCompanion copyWith(
      {Value<String>? accountUid,
      Value<String>? dateKey,
      Value<int>? waterMl,
      Value<int>? steps,
      Value<int>? mood,
      Value<String>? note,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return DailyLifestyleRecordsCompanion(
      accountUid: accountUid ?? this.accountUid,
      dateKey: dateKey ?? this.dateKey,
      waterMl: waterMl ?? this.waterMl,
      steps: steps ?? this.steps,
      mood: mood ?? this.mood,
      note: note ?? this.note,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountUid.present) {
      map['account_uid'] = Variable<String>(accountUid.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (waterMl.present) {
      map['water_ml'] = Variable<int>(waterMl.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (mood.present) {
      map['mood'] = Variable<int>(mood.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyLifestyleRecordsCompanion(')
          ..write('accountUid: $accountUid, ')
          ..write('dateKey: $dateKey, ')
          ..write('waterMl: $waterMl, ')
          ..write('steps: $steps, ')
          ..write('mood: $mood, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActivityRecordsTable extends ActivityRecords
    with TableInfo<$ActivityRecordsTable, ActivityRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivityRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _accountUidMeta =
      const VerificationMeta('accountUid');
  @override
  late final GeneratedColumn<String> accountUid = GeneratedColumn<String>(
      'account_uid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('default'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _minutesMeta =
      const VerificationMeta('minutes');
  @override
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
      'minutes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _caloriesMeta =
      const VerificationMeta('calories');
  @override
  late final GeneratedColumn<int> calories = GeneratedColumn<int>(
      'calories', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _distanceKmMeta =
      const VerificationMeta('distanceKm');
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
      'distance_km', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, accountUid, name, minutes, calories, distanceKm, note, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activity_records';
  @override
  VerificationContext validateIntegrity(Insertable<ActivityRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('account_uid')) {
      context.handle(
          _accountUidMeta,
          accountUid.isAcceptableOrUnknown(
              data['account_uid']!, _accountUidMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('minutes')) {
      context.handle(_minutesMeta,
          minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta));
    } else if (isInserting) {
      context.missing(_minutesMeta);
    }
    if (data.containsKey('calories')) {
      context.handle(_caloriesMeta,
          calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta));
    } else if (isInserting) {
      context.missing(_caloriesMeta);
    }
    if (data.containsKey('distance_km')) {
      context.handle(
          _distanceKmMeta,
          distanceKm.isAcceptableOrUnknown(
              data['distance_km']!, _distanceKmMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActivityRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivityRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      accountUid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_uid'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      minutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}minutes'])!,
      calories: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}calories'])!,
      distanceKm: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}distance_km']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ActivityRecordsTable createAlias(String alias) {
    return $ActivityRecordsTable(attachedDatabase, alias);
  }
}

class ActivityRecord extends DataClass implements Insertable<ActivityRecord> {
  final String id;
  final String accountUid;
  final String name;
  final int minutes;
  final int calories;
  final double? distanceKm;
  final String note;
  final DateTime createdAt;
  const ActivityRecord(
      {required this.id,
      required this.accountUid,
      required this.name,
      required this.minutes,
      required this.calories,
      this.distanceKm,
      required this.note,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['account_uid'] = Variable<String>(accountUid);
    map['name'] = Variable<String>(name);
    map['minutes'] = Variable<int>(minutes);
    map['calories'] = Variable<int>(calories);
    if (!nullToAbsent || distanceKm != null) {
      map['distance_km'] = Variable<double>(distanceKm);
    }
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ActivityRecordsCompanion toCompanion(bool nullToAbsent) {
    return ActivityRecordsCompanion(
      id: Value(id),
      accountUid: Value(accountUid),
      name: Value(name),
      minutes: Value(minutes),
      calories: Value(calories),
      distanceKm: distanceKm == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceKm),
      note: Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory ActivityRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivityRecord(
      id: serializer.fromJson<String>(json['id']),
      accountUid: serializer.fromJson<String>(json['accountUid']),
      name: serializer.fromJson<String>(json['name']),
      minutes: serializer.fromJson<int>(json['minutes']),
      calories: serializer.fromJson<int>(json['calories']),
      distanceKm: serializer.fromJson<double?>(json['distanceKm']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'accountUid': serializer.toJson<String>(accountUid),
      'name': serializer.toJson<String>(name),
      'minutes': serializer.toJson<int>(minutes),
      'calories': serializer.toJson<int>(calories),
      'distanceKm': serializer.toJson<double?>(distanceKm),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ActivityRecord copyWith(
          {String? id,
          String? accountUid,
          String? name,
          int? minutes,
          int? calories,
          Value<double?> distanceKm = const Value.absent(),
          String? note,
          DateTime? createdAt}) =>
      ActivityRecord(
        id: id ?? this.id,
        accountUid: accountUid ?? this.accountUid,
        name: name ?? this.name,
        minutes: minutes ?? this.minutes,
        calories: calories ?? this.calories,
        distanceKm: distanceKm.present ? distanceKm.value : this.distanceKm,
        note: note ?? this.note,
        createdAt: createdAt ?? this.createdAt,
      );
  ActivityRecord copyWithCompanion(ActivityRecordsCompanion data) {
    return ActivityRecord(
      id: data.id.present ? data.id.value : this.id,
      accountUid:
          data.accountUid.present ? data.accountUid.value : this.accountUid,
      name: data.name.present ? data.name.value : this.name,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
      calories: data.calories.present ? data.calories.value : this.calories,
      distanceKm:
          data.distanceKm.present ? data.distanceKm.value : this.distanceKm,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivityRecord(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('name: $name, ')
          ..write('minutes: $minutes, ')
          ..write('calories: $calories, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, accountUid, name, minutes, calories, distanceKm, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivityRecord &&
          other.id == this.id &&
          other.accountUid == this.accountUid &&
          other.name == this.name &&
          other.minutes == this.minutes &&
          other.calories == this.calories &&
          other.distanceKm == this.distanceKm &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class ActivityRecordsCompanion extends UpdateCompanion<ActivityRecord> {
  final Value<String> id;
  final Value<String> accountUid;
  final Value<String> name;
  final Value<int> minutes;
  final Value<int> calories;
  final Value<double?> distanceKm;
  final Value<String> note;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ActivityRecordsCompanion({
    this.id = const Value.absent(),
    this.accountUid = const Value.absent(),
    this.name = const Value.absent(),
    this.minutes = const Value.absent(),
    this.calories = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActivityRecordsCompanion.insert({
    required String id,
    this.accountUid = const Value.absent(),
    required String name,
    required int minutes,
    required int calories,
    this.distanceKm = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        minutes = Value(minutes),
        calories = Value(calories),
        createdAt = Value(createdAt);
  static Insertable<ActivityRecord> custom({
    Expression<String>? id,
    Expression<String>? accountUid,
    Expression<String>? name,
    Expression<int>? minutes,
    Expression<int>? calories,
    Expression<double>? distanceKm,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountUid != null) 'account_uid': accountUid,
      if (name != null) 'name': name,
      if (minutes != null) 'minutes': minutes,
      if (calories != null) 'calories': calories,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActivityRecordsCompanion copyWith(
      {Value<String>? id,
      Value<String>? accountUid,
      Value<String>? name,
      Value<int>? minutes,
      Value<int>? calories,
      Value<double?>? distanceKm,
      Value<String>? note,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return ActivityRecordsCompanion(
      id: id ?? this.id,
      accountUid: accountUid ?? this.accountUid,
      name: name ?? this.name,
      minutes: minutes ?? this.minutes,
      calories: calories ?? this.calories,
      distanceKm: distanceKm ?? this.distanceKm,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (accountUid.present) {
      map['account_uid'] = Variable<String>(accountUid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (calories.present) {
      map['calories'] = Variable<int>(calories.value);
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivityRecordsCompanion(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('name: $name, ')
          ..write('minutes: $minutes, ')
          ..write('calories: $calories, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FastRecordsTable extends FastRecords
    with TableInfo<$FastRecordsTable, FastRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FastRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _accountUidMeta =
      const VerificationMeta('accountUid');
  @override
  late final GeneratedColumn<String> accountUid = GeneratedColumn<String>(
      'account_uid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('default'));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endedAtMeta =
      const VerificationMeta('endedAt');
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
      'ended_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _goalHoursMeta =
      const VerificationMeta('goalHours');
  @override
  late final GeneratedColumn<int> goalHours = GeneratedColumn<int>(
      'goal_hours', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(16));
  @override
  List<GeneratedColumn> get $columns =>
      [id, accountUid, startedAt, endedAt, goalHours];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fast_records';
  @override
  VerificationContext validateIntegrity(Insertable<FastRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('account_uid')) {
      context.handle(
          _accountUidMeta,
          accountUid.isAcceptableOrUnknown(
              data['account_uid']!, _accountUidMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(_endedAtMeta,
          endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta));
    }
    if (data.containsKey('goal_hours')) {
      context.handle(_goalHoursMeta,
          goalHours.isAcceptableOrUnknown(data['goal_hours']!, _goalHoursMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FastRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FastRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      accountUid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_uid'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      endedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}ended_at']),
      goalHours: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}goal_hours'])!,
    );
  }

  @override
  $FastRecordsTable createAlias(String alias) {
    return $FastRecordsTable(attachedDatabase, alias);
  }
}

class FastRecord extends DataClass implements Insertable<FastRecord> {
  final String id;
  final String accountUid;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int goalHours;
  const FastRecord(
      {required this.id,
      required this.accountUid,
      required this.startedAt,
      this.endedAt,
      required this.goalHours});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['account_uid'] = Variable<String>(accountUid);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['goal_hours'] = Variable<int>(goalHours);
    return map;
  }

  FastRecordsCompanion toCompanion(bool nullToAbsent) {
    return FastRecordsCompanion(
      id: Value(id),
      accountUid: Value(accountUid),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      goalHours: Value(goalHours),
    );
  }

  factory FastRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FastRecord(
      id: serializer.fromJson<String>(json['id']),
      accountUid: serializer.fromJson<String>(json['accountUid']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      goalHours: serializer.fromJson<int>(json['goalHours']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'accountUid': serializer.toJson<String>(accountUid),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'goalHours': serializer.toJson<int>(goalHours),
    };
  }

  FastRecord copyWith(
          {String? id,
          String? accountUid,
          DateTime? startedAt,
          Value<DateTime?> endedAt = const Value.absent(),
          int? goalHours}) =>
      FastRecord(
        id: id ?? this.id,
        accountUid: accountUid ?? this.accountUid,
        startedAt: startedAt ?? this.startedAt,
        endedAt: endedAt.present ? endedAt.value : this.endedAt,
        goalHours: goalHours ?? this.goalHours,
      );
  FastRecord copyWithCompanion(FastRecordsCompanion data) {
    return FastRecord(
      id: data.id.present ? data.id.value : this.id,
      accountUid:
          data.accountUid.present ? data.accountUid.value : this.accountUid,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      goalHours: data.goalHours.present ? data.goalHours.value : this.goalHours,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FastRecord(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('goalHours: $goalHours')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, accountUid, startedAt, endedAt, goalHours);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FastRecord &&
          other.id == this.id &&
          other.accountUid == this.accountUid &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.goalHours == this.goalHours);
}

class FastRecordsCompanion extends UpdateCompanion<FastRecord> {
  final Value<String> id;
  final Value<String> accountUid;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<int> goalHours;
  final Value<int> rowid;
  const FastRecordsCompanion({
    this.id = const Value.absent(),
    this.accountUid = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.goalHours = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FastRecordsCompanion.insert({
    required String id,
    this.accountUid = const Value.absent(),
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.goalHours = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        startedAt = Value(startedAt);
  static Insertable<FastRecord> custom({
    Expression<String>? id,
    Expression<String>? accountUid,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? goalHours,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountUid != null) 'account_uid': accountUid,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (goalHours != null) 'goal_hours': goalHours,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FastRecordsCompanion copyWith(
      {Value<String>? id,
      Value<String>? accountUid,
      Value<DateTime>? startedAt,
      Value<DateTime?>? endedAt,
      Value<int>? goalHours,
      Value<int>? rowid}) {
    return FastRecordsCompanion(
      id: id ?? this.id,
      accountUid: accountUid ?? this.accountUid,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      goalHours: goalHours ?? this.goalHours,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (accountUid.present) {
      map['account_uid'] = Variable<String>(accountUid.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (goalHours.present) {
      map['goal_hours'] = Variable<int>(goalHours.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FastRecordsCompanion(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('goalHours: $goalHours, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FavoriteRecipeRecordsTable extends FavoriteRecipeRecords
    with TableInfo<$FavoriteRecipeRecordsTable, FavoriteRecipeRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteRecipeRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountUidMeta =
      const VerificationMeta('accountUid');
  @override
  late final GeneratedColumn<String> accountUid = GeneratedColumn<String>(
      'account_uid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('default'));
  static const VerificationMeta _recipeIdMeta =
      const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
      'recipe_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [accountUid, recipeId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_recipe_records';
  @override
  VerificationContext validateIntegrity(
      Insertable<FavoriteRecipeRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_uid')) {
      context.handle(
          _accountUidMeta,
          accountUid.isAcceptableOrUnknown(
              data['account_uid']!, _accountUidMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta,
          recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountUid, recipeId};
  @override
  FavoriteRecipeRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteRecipeRecord(
      accountUid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_uid'])!,
      recipeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recipe_id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FavoriteRecipeRecordsTable createAlias(String alias) {
    return $FavoriteRecipeRecordsTable(attachedDatabase, alias);
  }
}

class FavoriteRecipeRecord extends DataClass
    implements Insertable<FavoriteRecipeRecord> {
  final String accountUid;
  final String recipeId;
  final DateTime createdAt;
  const FavoriteRecipeRecord(
      {required this.accountUid,
      required this.recipeId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_uid'] = Variable<String>(accountUid);
    map['recipe_id'] = Variable<String>(recipeId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FavoriteRecipeRecordsCompanion toCompanion(bool nullToAbsent) {
    return FavoriteRecipeRecordsCompanion(
      accountUid: Value(accountUid),
      recipeId: Value(recipeId),
      createdAt: Value(createdAt),
    );
  }

  factory FavoriteRecipeRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteRecipeRecord(
      accountUid: serializer.fromJson<String>(json['accountUid']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountUid': serializer.toJson<String>(accountUid),
      'recipeId': serializer.toJson<String>(recipeId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FavoriteRecipeRecord copyWith(
          {String? accountUid, String? recipeId, DateTime? createdAt}) =>
      FavoriteRecipeRecord(
        accountUid: accountUid ?? this.accountUid,
        recipeId: recipeId ?? this.recipeId,
        createdAt: createdAt ?? this.createdAt,
      );
  FavoriteRecipeRecord copyWithCompanion(FavoriteRecipeRecordsCompanion data) {
    return FavoriteRecipeRecord(
      accountUid:
          data.accountUid.present ? data.accountUid.value : this.accountUid,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteRecipeRecord(')
          ..write('accountUid: $accountUid, ')
          ..write('recipeId: $recipeId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accountUid, recipeId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteRecipeRecord &&
          other.accountUid == this.accountUid &&
          other.recipeId == this.recipeId &&
          other.createdAt == this.createdAt);
}

class FavoriteRecipeRecordsCompanion
    extends UpdateCompanion<FavoriteRecipeRecord> {
  final Value<String> accountUid;
  final Value<String> recipeId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FavoriteRecipeRecordsCompanion({
    this.accountUid = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoriteRecipeRecordsCompanion.insert({
    this.accountUid = const Value.absent(),
    required String recipeId,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : recipeId = Value(recipeId),
        createdAt = Value(createdAt);
  static Insertable<FavoriteRecipeRecord> custom({
    Expression<String>? accountUid,
    Expression<String>? recipeId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountUid != null) 'account_uid': accountUid,
      if (recipeId != null) 'recipe_id': recipeId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoriteRecipeRecordsCompanion copyWith(
      {Value<String>? accountUid,
      Value<String>? recipeId,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return FavoriteRecipeRecordsCompanion(
      accountUid: accountUid ?? this.accountUid,
      recipeId: recipeId ?? this.recipeId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountUid.present) {
      map['account_uid'] = Variable<String>(accountUid.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteRecipeRecordsCompanion(')
          ..write('accountUid: $accountUid, ')
          ..write('recipeId: $recipeId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShoppingItemRecordsTable extends ShoppingItemRecords
    with TableInfo<$ShoppingItemRecordsTable, ShoppingItemRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShoppingItemRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountUidMeta =
      const VerificationMeta('accountUid');
  @override
  late final GeneratedColumn<String> accountUid = GeneratedColumn<String>(
      'account_uid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('default'));
  static const VerificationMeta _itemMeta = const VerificationMeta('item');
  @override
  late final GeneratedColumn<String> item = GeneratedColumn<String>(
      'item', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _checkedMeta =
      const VerificationMeta('checked');
  @override
  late final GeneratedColumn<bool> checked = GeneratedColumn<bool>(
      'checked', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("checked" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [accountUid, item, checked, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shopping_item_records';
  @override
  VerificationContext validateIntegrity(Insertable<ShoppingItemRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_uid')) {
      context.handle(
          _accountUidMeta,
          accountUid.isAcceptableOrUnknown(
              data['account_uid']!, _accountUidMeta));
    }
    if (data.containsKey('item')) {
      context.handle(
          _itemMeta, item.isAcceptableOrUnknown(data['item']!, _itemMeta));
    } else if (isInserting) {
      context.missing(_itemMeta);
    }
    if (data.containsKey('checked')) {
      context.handle(_checkedMeta,
          checked.isAcceptableOrUnknown(data['checked']!, _checkedMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountUid, item};
  @override
  ShoppingItemRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShoppingItemRecord(
      accountUid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_uid'])!,
      item: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item'])!,
      checked: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}checked'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ShoppingItemRecordsTable createAlias(String alias) {
    return $ShoppingItemRecordsTable(attachedDatabase, alias);
  }
}

class ShoppingItemRecord extends DataClass
    implements Insertable<ShoppingItemRecord> {
  final String accountUid;
  final String item;
  final bool checked;
  final DateTime createdAt;
  const ShoppingItemRecord(
      {required this.accountUid,
      required this.item,
      required this.checked,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_uid'] = Variable<String>(accountUid);
    map['item'] = Variable<String>(item);
    map['checked'] = Variable<bool>(checked);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ShoppingItemRecordsCompanion toCompanion(bool nullToAbsent) {
    return ShoppingItemRecordsCompanion(
      accountUid: Value(accountUid),
      item: Value(item),
      checked: Value(checked),
      createdAt: Value(createdAt),
    );
  }

  factory ShoppingItemRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShoppingItemRecord(
      accountUid: serializer.fromJson<String>(json['accountUid']),
      item: serializer.fromJson<String>(json['item']),
      checked: serializer.fromJson<bool>(json['checked']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountUid': serializer.toJson<String>(accountUid),
      'item': serializer.toJson<String>(item),
      'checked': serializer.toJson<bool>(checked),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ShoppingItemRecord copyWith(
          {String? accountUid,
          String? item,
          bool? checked,
          DateTime? createdAt}) =>
      ShoppingItemRecord(
        accountUid: accountUid ?? this.accountUid,
        item: item ?? this.item,
        checked: checked ?? this.checked,
        createdAt: createdAt ?? this.createdAt,
      );
  ShoppingItemRecord copyWithCompanion(ShoppingItemRecordsCompanion data) {
    return ShoppingItemRecord(
      accountUid:
          data.accountUid.present ? data.accountUid.value : this.accountUid,
      item: data.item.present ? data.item.value : this.item,
      checked: data.checked.present ? data.checked.value : this.checked,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingItemRecord(')
          ..write('accountUid: $accountUid, ')
          ..write('item: $item, ')
          ..write('checked: $checked, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accountUid, item, checked, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShoppingItemRecord &&
          other.accountUid == this.accountUid &&
          other.item == this.item &&
          other.checked == this.checked &&
          other.createdAt == this.createdAt);
}

class ShoppingItemRecordsCompanion extends UpdateCompanion<ShoppingItemRecord> {
  final Value<String> accountUid;
  final Value<String> item;
  final Value<bool> checked;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ShoppingItemRecordsCompanion({
    this.accountUid = const Value.absent(),
    this.item = const Value.absent(),
    this.checked = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShoppingItemRecordsCompanion.insert({
    this.accountUid = const Value.absent(),
    required String item,
    this.checked = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : item = Value(item),
        createdAt = Value(createdAt);
  static Insertable<ShoppingItemRecord> custom({
    Expression<String>? accountUid,
    Expression<String>? item,
    Expression<bool>? checked,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountUid != null) 'account_uid': accountUid,
      if (item != null) 'item': item,
      if (checked != null) 'checked': checked,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShoppingItemRecordsCompanion copyWith(
      {Value<String>? accountUid,
      Value<String>? item,
      Value<bool>? checked,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return ShoppingItemRecordsCompanion(
      accountUid: accountUid ?? this.accountUid,
      item: item ?? this.item,
      checked: checked ?? this.checked,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountUid.present) {
      map['account_uid'] = Variable<String>(accountUid.value);
    }
    if (item.present) {
      map['item'] = Variable<String>(item.value);
    }
    if (checked.present) {
      map['checked'] = Variable<bool>(checked.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingItemRecordsCompanion(')
          ..write('accountUid: $accountUid, ')
          ..write('item: $item, ')
          ..write('checked: $checked, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipeCacheRecordsTable extends RecipeCacheRecords
    with TableInfo<$RecipeCacheRecordsTable, RecipeCacheRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeCacheRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cacheKeyMeta =
      const VerificationMeta('cacheKey');
  @override
  late final GeneratedColumn<String> cacheKey = GeneratedColumn<String>(
      'cache_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cachedAtMsMeta =
      const VerificationMeta('cachedAtMs');
  @override
  late final GeneratedColumn<int> cachedAtMs = GeneratedColumn<int>(
      'cached_at_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _expiresAtMsMeta =
      const VerificationMeta('expiresAtMs');
  @override
  late final GeneratedColumn<int> expiresAtMs = GeneratedColumn<int>(
      'expires_at_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lastAccessedAtMsMeta =
      const VerificationMeta('lastAccessedAtMs');
  @override
  late final GeneratedColumn<int> lastAccessedAtMs = GeneratedColumn<int>(
      'last_accessed_at_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [cacheKey, payloadJson, cachedAtMs, expiresAtMs, lastAccessedAtMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_cache_records';
  @override
  VerificationContext validateIntegrity(Insertable<RecipeCacheRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cache_key')) {
      context.handle(_cacheKeyMeta,
          cacheKey.isAcceptableOrUnknown(data['cache_key']!, _cacheKeyMeta));
    } else if (isInserting) {
      context.missing(_cacheKeyMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('cached_at_ms')) {
      context.handle(
          _cachedAtMsMeta,
          cachedAtMs.isAcceptableOrUnknown(
              data['cached_at_ms']!, _cachedAtMsMeta));
    } else if (isInserting) {
      context.missing(_cachedAtMsMeta);
    }
    if (data.containsKey('expires_at_ms')) {
      context.handle(
          _expiresAtMsMeta,
          expiresAtMs.isAcceptableOrUnknown(
              data['expires_at_ms']!, _expiresAtMsMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMsMeta);
    }
    if (data.containsKey('last_accessed_at_ms')) {
      context.handle(
          _lastAccessedAtMsMeta,
          lastAccessedAtMs.isAcceptableOrUnknown(
              data['last_accessed_at_ms']!, _lastAccessedAtMsMeta));
    } else if (isInserting) {
      context.missing(_lastAccessedAtMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cacheKey};
  @override
  RecipeCacheRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeCacheRecord(
      cacheKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cache_key'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      cachedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cached_at_ms'])!,
      expiresAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}expires_at_ms'])!,
      lastAccessedAtMs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}last_accessed_at_ms'])!,
    );
  }

  @override
  $RecipeCacheRecordsTable createAlias(String alias) {
    return $RecipeCacheRecordsTable(attachedDatabase, alias);
  }
}

class RecipeCacheRecord extends DataClass
    implements Insertable<RecipeCacheRecord> {
  final String cacheKey;
  final String payloadJson;
  final int cachedAtMs;
  final int expiresAtMs;
  final int lastAccessedAtMs;
  const RecipeCacheRecord(
      {required this.cacheKey,
      required this.payloadJson,
      required this.cachedAtMs,
      required this.expiresAtMs,
      required this.lastAccessedAtMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cache_key'] = Variable<String>(cacheKey);
    map['payload_json'] = Variable<String>(payloadJson);
    map['cached_at_ms'] = Variable<int>(cachedAtMs);
    map['expires_at_ms'] = Variable<int>(expiresAtMs);
    map['last_accessed_at_ms'] = Variable<int>(lastAccessedAtMs);
    return map;
  }

  RecipeCacheRecordsCompanion toCompanion(bool nullToAbsent) {
    return RecipeCacheRecordsCompanion(
      cacheKey: Value(cacheKey),
      payloadJson: Value(payloadJson),
      cachedAtMs: Value(cachedAtMs),
      expiresAtMs: Value(expiresAtMs),
      lastAccessedAtMs: Value(lastAccessedAtMs),
    );
  }

  factory RecipeCacheRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeCacheRecord(
      cacheKey: serializer.fromJson<String>(json['cacheKey']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      cachedAtMs: serializer.fromJson<int>(json['cachedAtMs']),
      expiresAtMs: serializer.fromJson<int>(json['expiresAtMs']),
      lastAccessedAtMs: serializer.fromJson<int>(json['lastAccessedAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cacheKey': serializer.toJson<String>(cacheKey),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'cachedAtMs': serializer.toJson<int>(cachedAtMs),
      'expiresAtMs': serializer.toJson<int>(expiresAtMs),
      'lastAccessedAtMs': serializer.toJson<int>(lastAccessedAtMs),
    };
  }

  RecipeCacheRecord copyWith(
          {String? cacheKey,
          String? payloadJson,
          int? cachedAtMs,
          int? expiresAtMs,
          int? lastAccessedAtMs}) =>
      RecipeCacheRecord(
        cacheKey: cacheKey ?? this.cacheKey,
        payloadJson: payloadJson ?? this.payloadJson,
        cachedAtMs: cachedAtMs ?? this.cachedAtMs,
        expiresAtMs: expiresAtMs ?? this.expiresAtMs,
        lastAccessedAtMs: lastAccessedAtMs ?? this.lastAccessedAtMs,
      );
  RecipeCacheRecord copyWithCompanion(RecipeCacheRecordsCompanion data) {
    return RecipeCacheRecord(
      cacheKey: data.cacheKey.present ? data.cacheKey.value : this.cacheKey,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      cachedAtMs:
          data.cachedAtMs.present ? data.cachedAtMs.value : this.cachedAtMs,
      expiresAtMs:
          data.expiresAtMs.present ? data.expiresAtMs.value : this.expiresAtMs,
      lastAccessedAtMs: data.lastAccessedAtMs.present
          ? data.lastAccessedAtMs.value
          : this.lastAccessedAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeCacheRecord(')
          ..write('cacheKey: $cacheKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('cachedAtMs: $cachedAtMs, ')
          ..write('expiresAtMs: $expiresAtMs, ')
          ..write('lastAccessedAtMs: $lastAccessedAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      cacheKey, payloadJson, cachedAtMs, expiresAtMs, lastAccessedAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeCacheRecord &&
          other.cacheKey == this.cacheKey &&
          other.payloadJson == this.payloadJson &&
          other.cachedAtMs == this.cachedAtMs &&
          other.expiresAtMs == this.expiresAtMs &&
          other.lastAccessedAtMs == this.lastAccessedAtMs);
}

class RecipeCacheRecordsCompanion extends UpdateCompanion<RecipeCacheRecord> {
  final Value<String> cacheKey;
  final Value<String> payloadJson;
  final Value<int> cachedAtMs;
  final Value<int> expiresAtMs;
  final Value<int> lastAccessedAtMs;
  final Value<int> rowid;
  const RecipeCacheRecordsCompanion({
    this.cacheKey = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.cachedAtMs = const Value.absent(),
    this.expiresAtMs = const Value.absent(),
    this.lastAccessedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipeCacheRecordsCompanion.insert({
    required String cacheKey,
    required String payloadJson,
    required int cachedAtMs,
    required int expiresAtMs,
    required int lastAccessedAtMs,
    this.rowid = const Value.absent(),
  })  : cacheKey = Value(cacheKey),
        payloadJson = Value(payloadJson),
        cachedAtMs = Value(cachedAtMs),
        expiresAtMs = Value(expiresAtMs),
        lastAccessedAtMs = Value(lastAccessedAtMs);
  static Insertable<RecipeCacheRecord> custom({
    Expression<String>? cacheKey,
    Expression<String>? payloadJson,
    Expression<int>? cachedAtMs,
    Expression<int>? expiresAtMs,
    Expression<int>? lastAccessedAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cacheKey != null) 'cache_key': cacheKey,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (cachedAtMs != null) 'cached_at_ms': cachedAtMs,
      if (expiresAtMs != null) 'expires_at_ms': expiresAtMs,
      if (lastAccessedAtMs != null) 'last_accessed_at_ms': lastAccessedAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipeCacheRecordsCompanion copyWith(
      {Value<String>? cacheKey,
      Value<String>? payloadJson,
      Value<int>? cachedAtMs,
      Value<int>? expiresAtMs,
      Value<int>? lastAccessedAtMs,
      Value<int>? rowid}) {
    return RecipeCacheRecordsCompanion(
      cacheKey: cacheKey ?? this.cacheKey,
      payloadJson: payloadJson ?? this.payloadJson,
      cachedAtMs: cachedAtMs ?? this.cachedAtMs,
      expiresAtMs: expiresAtMs ?? this.expiresAtMs,
      lastAccessedAtMs: lastAccessedAtMs ?? this.lastAccessedAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cacheKey.present) {
      map['cache_key'] = Variable<String>(cacheKey.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (cachedAtMs.present) {
      map['cached_at_ms'] = Variable<int>(cachedAtMs.value);
    }
    if (expiresAtMs.present) {
      map['expires_at_ms'] = Variable<int>(expiresAtMs.value);
    }
    if (lastAccessedAtMs.present) {
      map['last_accessed_at_ms'] = Variable<int>(lastAccessedAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeCacheRecordsCompanion(')
          ..write('cacheKey: $cacheKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('cachedAtMs: $cachedAtMs, ')
          ..write('expiresAtMs: $expiresAtMs, ')
          ..write('lastAccessedAtMs: $lastAccessedAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipeTranslationRecordsTable extends RecipeTranslationRecords
    with TableInfo<$RecipeTranslationRecordsTable, RecipeTranslationRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeTranslationRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recipeIdMeta =
      const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
      'recipe_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _languageMeta =
      const VerificationMeta('language');
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
      'language', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMsMeta =
      const VerificationMeta('updatedAtMs');
  @override
  late final GeneratedColumn<int> updatedAtMs = GeneratedColumn<int>(
      'updated_at_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [recipeId, language, kind, payloadJson, updatedAtMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_translation_records';
  @override
  VerificationContext validateIntegrity(
      Insertable<RecipeTranslationRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta,
          recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('language')) {
      context.handle(_languageMeta,
          language.isAcceptableOrUnknown(data['language']!, _languageMeta));
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at_ms')) {
      context.handle(
          _updatedAtMsMeta,
          updatedAtMs.isAcceptableOrUnknown(
              data['updated_at_ms']!, _updatedAtMsMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recipeId, language, kind};
  @override
  RecipeTranslationRecord map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeTranslationRecord(
      recipeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recipe_id'])!,
      language: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      updatedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_ms'])!,
    );
  }

  @override
  $RecipeTranslationRecordsTable createAlias(String alias) {
    return $RecipeTranslationRecordsTable(attachedDatabase, alias);
  }
}

class RecipeTranslationRecord extends DataClass
    implements Insertable<RecipeTranslationRecord> {
  final String recipeId;
  final String language;
  final String kind;
  final String payloadJson;
  final int updatedAtMs;
  const RecipeTranslationRecord(
      {required this.recipeId,
      required this.language,
      required this.kind,
      required this.payloadJson,
      required this.updatedAtMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['recipe_id'] = Variable<String>(recipeId);
    map['language'] = Variable<String>(language);
    map['kind'] = Variable<String>(kind);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at_ms'] = Variable<int>(updatedAtMs);
    return map;
  }

  RecipeTranslationRecordsCompanion toCompanion(bool nullToAbsent) {
    return RecipeTranslationRecordsCompanion(
      recipeId: Value(recipeId),
      language: Value(language),
      kind: Value(kind),
      payloadJson: Value(payloadJson),
      updatedAtMs: Value(updatedAtMs),
    );
  }

  factory RecipeTranslationRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeTranslationRecord(
      recipeId: serializer.fromJson<String>(json['recipeId']),
      language: serializer.fromJson<String>(json['language']),
      kind: serializer.fromJson<String>(json['kind']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAtMs: serializer.fromJson<int>(json['updatedAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recipeId': serializer.toJson<String>(recipeId),
      'language': serializer.toJson<String>(language),
      'kind': serializer.toJson<String>(kind),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAtMs': serializer.toJson<int>(updatedAtMs),
    };
  }

  RecipeTranslationRecord copyWith(
          {String? recipeId,
          String? language,
          String? kind,
          String? payloadJson,
          int? updatedAtMs}) =>
      RecipeTranslationRecord(
        recipeId: recipeId ?? this.recipeId,
        language: language ?? this.language,
        kind: kind ?? this.kind,
        payloadJson: payloadJson ?? this.payloadJson,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      );
  RecipeTranslationRecord copyWithCompanion(
      RecipeTranslationRecordsCompanion data) {
    return RecipeTranslationRecord(
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      language: data.language.present ? data.language.value : this.language,
      kind: data.kind.present ? data.kind.value : this.kind,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      updatedAtMs:
          data.updatedAtMs.present ? data.updatedAtMs.value : this.updatedAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeTranslationRecord(')
          ..write('recipeId: $recipeId, ')
          ..write('language: $language, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAtMs: $updatedAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(recipeId, language, kind, payloadJson, updatedAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeTranslationRecord &&
          other.recipeId == this.recipeId &&
          other.language == this.language &&
          other.kind == this.kind &&
          other.payloadJson == this.payloadJson &&
          other.updatedAtMs == this.updatedAtMs);
}

class RecipeTranslationRecordsCompanion
    extends UpdateCompanion<RecipeTranslationRecord> {
  final Value<String> recipeId;
  final Value<String> language;
  final Value<String> kind;
  final Value<String> payloadJson;
  final Value<int> updatedAtMs;
  final Value<int> rowid;
  const RecipeTranslationRecordsCompanion({
    this.recipeId = const Value.absent(),
    this.language = const Value.absent(),
    this.kind = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipeTranslationRecordsCompanion.insert({
    required String recipeId,
    required String language,
    required String kind,
    required String payloadJson,
    required int updatedAtMs,
    this.rowid = const Value.absent(),
  })  : recipeId = Value(recipeId),
        language = Value(language),
        kind = Value(kind),
        payloadJson = Value(payloadJson),
        updatedAtMs = Value(updatedAtMs);
  static Insertable<RecipeTranslationRecord> custom({
    Expression<String>? recipeId,
    Expression<String>? language,
    Expression<String>? kind,
    Expression<String>? payloadJson,
    Expression<int>? updatedAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recipeId != null) 'recipe_id': recipeId,
      if (language != null) 'language': language,
      if (kind != null) 'kind': kind,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAtMs != null) 'updated_at_ms': updatedAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipeTranslationRecordsCompanion copyWith(
      {Value<String>? recipeId,
      Value<String>? language,
      Value<String>? kind,
      Value<String>? payloadJson,
      Value<int>? updatedAtMs,
      Value<int>? rowid}) {
    return RecipeTranslationRecordsCompanion(
      recipeId: recipeId ?? this.recipeId,
      language: language ?? this.language,
      kind: kind ?? this.kind,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAtMs.present) {
      map['updated_at_ms'] = Variable<int>(updatedAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeTranslationRecordsCompanion(')
          ..write('recipeId: $recipeId, ')
          ..write('language: $language, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueRecordsTable extends SyncQueueRecords
    with TableInfo<$SyncQueueRecordsTable, SyncQueueRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _accountUidMeta =
      const VerificationMeta('accountUid');
  @override
  late final GeneratedColumn<String> accountUid = GeneratedColumn<String>(
      'account_uid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('default'));
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _nextRetryAtMeta =
      const VerificationMeta('nextRetryAt');
  @override
  late final GeneratedColumn<DateTime> nextRetryAt = GeneratedColumn<DateTime>(
      'next_retry_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        accountUid,
        entityType,
        entityId,
        operation,
        payloadJson,
        attempts,
        nextRetryAt,
        lastError,
        status,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue_records';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQueueRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_uid')) {
      context.handle(
          _accountUidMeta,
          accountUid.isAcceptableOrUnknown(
              data['account_uid']!, _accountUidMeta));
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
          _nextRetryAtMeta,
          nextRetryAt.isAcceptableOrUnknown(
              data['next_retry_at']!, _nextRetryAtMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      accountUid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_uid'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      nextRetryAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}next_retry_at']),
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $SyncQueueRecordsTable createAlias(String alias) {
    return $SyncQueueRecordsTable(attachedDatabase, alias);
  }
}

class SyncQueueRecord extends DataClass implements Insertable<SyncQueueRecord> {
  final int id;
  final String accountUid;
  final String entityType;
  final String entityId;
  final String operation;
  final String payloadJson;
  final int attempts;
  final DateTime? nextRetryAt;
  final String? lastError;
  final String status;
  final DateTime createdAt;
  const SyncQueueRecord(
      {required this.id,
      required this.accountUid,
      required this.entityType,
      required this.entityId,
      required this.operation,
      required this.payloadJson,
      required this.attempts,
      this.nextRetryAt,
      this.lastError,
      required this.status,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_uid'] = Variable<String>(accountUid);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncQueueRecordsCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueRecordsCompanion(
      id: Value(id),
      accountUid: Value(accountUid),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      attempts: Value(attempts),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQueueRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueRecord(
      id: serializer.fromJson<int>(json['id']),
      accountUid: serializer.fromJson<String>(json['accountUid']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      attempts: serializer.fromJson<int>(json['attempts']),
      nextRetryAt: serializer.fromJson<DateTime?>(json['nextRetryAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountUid': serializer.toJson<String>(accountUid),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'attempts': serializer.toJson<int>(attempts),
      'nextRetryAt': serializer.toJson<DateTime?>(nextRetryAt),
      'lastError': serializer.toJson<String?>(lastError),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncQueueRecord copyWith(
          {int? id,
          String? accountUid,
          String? entityType,
          String? entityId,
          String? operation,
          String? payloadJson,
          int? attempts,
          Value<DateTime?> nextRetryAt = const Value.absent(),
          Value<String?> lastError = const Value.absent(),
          String? status,
          DateTime? createdAt}) =>
      SyncQueueRecord(
        id: id ?? this.id,
        accountUid: accountUid ?? this.accountUid,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        operation: operation ?? this.operation,
        payloadJson: payloadJson ?? this.payloadJson,
        attempts: attempts ?? this.attempts,
        nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
        lastError: lastError.present ? lastError.value : this.lastError,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
      );
  SyncQueueRecord copyWithCompanion(SyncQueueRecordsCompanion data) {
    return SyncQueueRecord(
      id: data.id.present ? data.id.value : this.id,
      accountUid:
          data.accountUid.present ? data.accountUid.value : this.accountUid,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      nextRetryAt:
          data.nextRetryAt.present ? data.nextRetryAt.value : this.nextRetryAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueRecord(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attempts: $attempts, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      accountUid,
      entityType,
      entityId,
      operation,
      payloadJson,
      attempts,
      nextRetryAt,
      lastError,
      status,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueRecord &&
          other.id == this.id &&
          other.accountUid == this.accountUid &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.attempts == this.attempts &&
          other.nextRetryAt == this.nextRetryAt &&
          other.lastError == this.lastError &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class SyncQueueRecordsCompanion extends UpdateCompanion<SyncQueueRecord> {
  final Value<int> id;
  final Value<String> accountUid;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<int> attempts;
  final Value<DateTime?> nextRetryAt;
  final Value<String?> lastError;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const SyncQueueRecordsCompanion({
    this.id = const Value.absent(),
    this.accountUid = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SyncQueueRecordsCompanion.insert({
    this.id = const Value.absent(),
    this.accountUid = const Value.absent(),
    required String entityType,
    required String entityId,
    required String operation,
    required String payloadJson,
    this.attempts = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
  })  : entityType = Value(entityType),
        entityId = Value(entityId),
        operation = Value(operation),
        payloadJson = Value(payloadJson),
        createdAt = Value(createdAt);
  static Insertable<SyncQueueRecord> custom({
    Expression<int>? id,
    Expression<String>? accountUid,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<int>? attempts,
    Expression<DateTime>? nextRetryAt,
    Expression<String>? lastError,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountUid != null) 'account_uid': accountUid,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (attempts != null) 'attempts': attempts,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (lastError != null) 'last_error': lastError,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SyncQueueRecordsCompanion copyWith(
      {Value<int>? id,
      Value<String>? accountUid,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? operation,
      Value<String>? payloadJson,
      Value<int>? attempts,
      Value<DateTime?>? nextRetryAt,
      Value<String?>? lastError,
      Value<String>? status,
      Value<DateTime>? createdAt}) {
    return SyncQueueRecordsCompanion(
      id: id ?? this.id,
      accountUid: accountUid ?? this.accountUid,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      attempts: attempts ?? this.attempts,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      lastError: lastError ?? this.lastError,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountUid.present) {
      map['account_uid'] = Variable<String>(accountUid.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueRecordsCompanion(')
          ..write('id: $id, ')
          ..write('accountUid: $accountUid, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attempts: $attempts, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MealRecordsTable mealRecords = $MealRecordsTable(this);
  late final $WeightRecordsTable weightRecords = $WeightRecordsTable(this);
  late final $DailyLifestyleRecordsTable dailyLifestyleRecords =
      $DailyLifestyleRecordsTable(this);
  late final $ActivityRecordsTable activityRecords =
      $ActivityRecordsTable(this);
  late final $FastRecordsTable fastRecords = $FastRecordsTable(this);
  late final $FavoriteRecipeRecordsTable favoriteRecipeRecords =
      $FavoriteRecipeRecordsTable(this);
  late final $ShoppingItemRecordsTable shoppingItemRecords =
      $ShoppingItemRecordsTable(this);
  late final $RecipeCacheRecordsTable recipeCacheRecords =
      $RecipeCacheRecordsTable(this);
  late final $RecipeTranslationRecordsTable recipeTranslationRecords =
      $RecipeTranslationRecordsTable(this);
  late final $SyncQueueRecordsTable syncQueueRecords =
      $SyncQueueRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        mealRecords,
        weightRecords,
        dailyLifestyleRecords,
        activityRecords,
        fastRecords,
        favoriteRecipeRecords,
        shoppingItemRecords,
        recipeCacheRecords,
        recipeTranslationRecords,
        syncQueueRecords
      ];
}

typedef $$MealRecordsTableCreateCompanionBuilder = MealRecordsCompanion
    Function({
  required String id,
  Value<String> accountUid,
  Value<String?> remoteMealId,
  Value<String?> remoteItemId,
  required String name,
  required int calories,
  required double protein,
  required double carbs,
  required double fat,
  required String serving,
  Value<double?> servingGrams,
  Value<String> mealType,
  Value<String?> imagePath,
  required DateTime timestamp,
  Value<String> syncStatus,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$MealRecordsTableUpdateCompanionBuilder = MealRecordsCompanion
    Function({
  Value<String> id,
  Value<String> accountUid,
  Value<String?> remoteMealId,
  Value<String?> remoteItemId,
  Value<String> name,
  Value<int> calories,
  Value<double> protein,
  Value<double> carbs,
  Value<double> fat,
  Value<String> serving,
  Value<double?> servingGrams,
  Value<String> mealType,
  Value<String?> imagePath,
  Value<DateTime> timestamp,
  Value<String> syncStatus,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$MealRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remoteMealId => $composableBuilder(
      column: $table.remoteMealId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remoteItemId => $composableBuilder(
      column: $table.remoteItemId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get calories => $composableBuilder(
      column: $table.calories, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get protein => $composableBuilder(
      column: $table.protein, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get carbs => $composableBuilder(
      column: $table.carbs, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fat => $composableBuilder(
      column: $table.fat, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serving => $composableBuilder(
      column: $table.serving, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get servingGrams => $composableBuilder(
      column: $table.servingGrams, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mealType => $composableBuilder(
      column: $table.mealType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$MealRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remoteMealId => $composableBuilder(
      column: $table.remoteMealId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remoteItemId => $composableBuilder(
      column: $table.remoteItemId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get calories => $composableBuilder(
      column: $table.calories, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get protein => $composableBuilder(
      column: $table.protein, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get carbs => $composableBuilder(
      column: $table.carbs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fat => $composableBuilder(
      column: $table.fat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serving => $composableBuilder(
      column: $table.serving, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get servingGrams => $composableBuilder(
      column: $table.servingGrams,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mealType => $composableBuilder(
      column: $table.mealType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$MealRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => column);

  GeneratedColumn<String> get remoteMealId => $composableBuilder(
      column: $table.remoteMealId, builder: (column) => column);

  GeneratedColumn<String> get remoteItemId => $composableBuilder(
      column: $table.remoteItemId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get protein =>
      $composableBuilder(column: $table.protein, builder: (column) => column);

  GeneratedColumn<double> get carbs =>
      $composableBuilder(column: $table.carbs, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);

  GeneratedColumn<String> get serving =>
      $composableBuilder(column: $table.serving, builder: (column) => column);

  GeneratedColumn<double> get servingGrams => $composableBuilder(
      column: $table.servingGrams, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MealRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MealRecordsTable,
    MealRecord,
    $$MealRecordsTableFilterComposer,
    $$MealRecordsTableOrderingComposer,
    $$MealRecordsTableAnnotationComposer,
    $$MealRecordsTableCreateCompanionBuilder,
    $$MealRecordsTableUpdateCompanionBuilder,
    (MealRecord, BaseReferences<_$AppDatabase, $MealRecordsTable, MealRecord>),
    MealRecord,
    PrefetchHooks Function()> {
  $$MealRecordsTableTableManager(_$AppDatabase db, $MealRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> accountUid = const Value.absent(),
            Value<String?> remoteMealId = const Value.absent(),
            Value<String?> remoteItemId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> calories = const Value.absent(),
            Value<double> protein = const Value.absent(),
            Value<double> carbs = const Value.absent(),
            Value<double> fat = const Value.absent(),
            Value<String> serving = const Value.absent(),
            Value<double?> servingGrams = const Value.absent(),
            Value<String> mealType = const Value.absent(),
            Value<String?> imagePath = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MealRecordsCompanion(
            id: id,
            accountUid: accountUid,
            remoteMealId: remoteMealId,
            remoteItemId: remoteItemId,
            name: name,
            calories: calories,
            protein: protein,
            carbs: carbs,
            fat: fat,
            serving: serving,
            servingGrams: servingGrams,
            mealType: mealType,
            imagePath: imagePath,
            timestamp: timestamp,
            syncStatus: syncStatus,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String> accountUid = const Value.absent(),
            Value<String?> remoteMealId = const Value.absent(),
            Value<String?> remoteItemId = const Value.absent(),
            required String name,
            required int calories,
            required double protein,
            required double carbs,
            required double fat,
            required String serving,
            Value<double?> servingGrams = const Value.absent(),
            Value<String> mealType = const Value.absent(),
            Value<String?> imagePath = const Value.absent(),
            required DateTime timestamp,
            Value<String> syncStatus = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              MealRecordsCompanion.insert(
            id: id,
            accountUid: accountUid,
            remoteMealId: remoteMealId,
            remoteItemId: remoteItemId,
            name: name,
            calories: calories,
            protein: protein,
            carbs: carbs,
            fat: fat,
            serving: serving,
            servingGrams: servingGrams,
            mealType: mealType,
            imagePath: imagePath,
            timestamp: timestamp,
            syncStatus: syncStatus,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MealRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MealRecordsTable,
    MealRecord,
    $$MealRecordsTableFilterComposer,
    $$MealRecordsTableOrderingComposer,
    $$MealRecordsTableAnnotationComposer,
    $$MealRecordsTableCreateCompanionBuilder,
    $$MealRecordsTableUpdateCompanionBuilder,
    (MealRecord, BaseReferences<_$AppDatabase, $MealRecordsTable, MealRecord>),
    MealRecord,
    PrefetchHooks Function()>;
typedef $$WeightRecordsTableCreateCompanionBuilder = WeightRecordsCompanion
    Function({
  required String id,
  Value<String> accountUid,
  Value<String?> remoteId,
  required double weightKg,
  Value<DateTime?> recordedOn,
  Value<bool> isLegacy,
  Value<String?> note,
  Value<String> syncStatus,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$WeightRecordsTableUpdateCompanionBuilder = WeightRecordsCompanion
    Function({
  Value<String> id,
  Value<String> accountUid,
  Value<String?> remoteId,
  Value<double> weightKg,
  Value<DateTime?> recordedOn,
  Value<bool> isLegacy,
  Value<String?> note,
  Value<String> syncStatus,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$WeightRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $WeightRecordsTable> {
  $$WeightRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remoteId => $composableBuilder(
      column: $table.remoteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weightKg => $composableBuilder(
      column: $table.weightKg, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get recordedOn => $composableBuilder(
      column: $table.recordedOn, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isLegacy => $composableBuilder(
      column: $table.isLegacy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$WeightRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeightRecordsTable> {
  $$WeightRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remoteId => $composableBuilder(
      column: $table.remoteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weightKg => $composableBuilder(
      column: $table.weightKg, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedOn => $composableBuilder(
      column: $table.recordedOn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isLegacy => $composableBuilder(
      column: $table.isLegacy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$WeightRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeightRecordsTable> {
  $$WeightRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => column);

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedOn => $composableBuilder(
      column: $table.recordedOn, builder: (column) => column);

  GeneratedColumn<bool> get isLegacy =>
      $composableBuilder(column: $table.isLegacy, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$WeightRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WeightRecordsTable,
    WeightRecord,
    $$WeightRecordsTableFilterComposer,
    $$WeightRecordsTableOrderingComposer,
    $$WeightRecordsTableAnnotationComposer,
    $$WeightRecordsTableCreateCompanionBuilder,
    $$WeightRecordsTableUpdateCompanionBuilder,
    (
      WeightRecord,
      BaseReferences<_$AppDatabase, $WeightRecordsTable, WeightRecord>
    ),
    WeightRecord,
    PrefetchHooks Function()> {
  $$WeightRecordsTableTableManager(_$AppDatabase db, $WeightRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeightRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeightRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeightRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> accountUid = const Value.absent(),
            Value<String?> remoteId = const Value.absent(),
            Value<double> weightKg = const Value.absent(),
            Value<DateTime?> recordedOn = const Value.absent(),
            Value<bool> isLegacy = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WeightRecordsCompanion(
            id: id,
            accountUid: accountUid,
            remoteId: remoteId,
            weightKg: weightKg,
            recordedOn: recordedOn,
            isLegacy: isLegacy,
            note: note,
            syncStatus: syncStatus,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String> accountUid = const Value.absent(),
            Value<String?> remoteId = const Value.absent(),
            required double weightKg,
            Value<DateTime?> recordedOn = const Value.absent(),
            Value<bool> isLegacy = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WeightRecordsCompanion.insert(
            id: id,
            accountUid: accountUid,
            remoteId: remoteId,
            weightKg: weightKg,
            recordedOn: recordedOn,
            isLegacy: isLegacy,
            note: note,
            syncStatus: syncStatus,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WeightRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WeightRecordsTable,
    WeightRecord,
    $$WeightRecordsTableFilterComposer,
    $$WeightRecordsTableOrderingComposer,
    $$WeightRecordsTableAnnotationComposer,
    $$WeightRecordsTableCreateCompanionBuilder,
    $$WeightRecordsTableUpdateCompanionBuilder,
    (
      WeightRecord,
      BaseReferences<_$AppDatabase, $WeightRecordsTable, WeightRecord>
    ),
    WeightRecord,
    PrefetchHooks Function()>;
typedef $$DailyLifestyleRecordsTableCreateCompanionBuilder
    = DailyLifestyleRecordsCompanion Function({
  Value<String> accountUid,
  required String dateKey,
  Value<int> waterMl,
  Value<int> steps,
  Value<int> mood,
  Value<String> note,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$DailyLifestyleRecordsTableUpdateCompanionBuilder
    = DailyLifestyleRecordsCompanion Function({
  Value<String> accountUid,
  Value<String> dateKey,
  Value<int> waterMl,
  Value<int> steps,
  Value<int> mood,
  Value<String> note,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$DailyLifestyleRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyLifestyleRecordsTable> {
  $$DailyLifestyleRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get waterMl => $composableBuilder(
      column: $table.waterMl, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get steps => $composableBuilder(
      column: $table.steps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get mood => $composableBuilder(
      column: $table.mood, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$DailyLifestyleRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyLifestyleRecordsTable> {
  $$DailyLifestyleRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get waterMl => $composableBuilder(
      column: $table.waterMl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get steps => $composableBuilder(
      column: $table.steps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get mood => $composableBuilder(
      column: $table.mood, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$DailyLifestyleRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyLifestyleRecordsTable> {
  $$DailyLifestyleRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get waterMl =>
      $composableBuilder(column: $table.waterMl, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<int> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DailyLifestyleRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyLifestyleRecordsTable,
    DailyLifestyleRecord,
    $$DailyLifestyleRecordsTableFilterComposer,
    $$DailyLifestyleRecordsTableOrderingComposer,
    $$DailyLifestyleRecordsTableAnnotationComposer,
    $$DailyLifestyleRecordsTableCreateCompanionBuilder,
    $$DailyLifestyleRecordsTableUpdateCompanionBuilder,
    (
      DailyLifestyleRecord,
      BaseReferences<_$AppDatabase, $DailyLifestyleRecordsTable,
          DailyLifestyleRecord>
    ),
    DailyLifestyleRecord,
    PrefetchHooks Function()> {
  $$DailyLifestyleRecordsTableTableManager(
      _$AppDatabase db, $DailyLifestyleRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyLifestyleRecordsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyLifestyleRecordsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyLifestyleRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> accountUid = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<int> waterMl = const Value.absent(),
            Value<int> steps = const Value.absent(),
            Value<int> mood = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DailyLifestyleRecordsCompanion(
            accountUid: accountUid,
            dateKey: dateKey,
            waterMl: waterMl,
            steps: steps,
            mood: mood,
            note: note,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> accountUid = const Value.absent(),
            required String dateKey,
            Value<int> waterMl = const Value.absent(),
            Value<int> steps = const Value.absent(),
            Value<int> mood = const Value.absent(),
            Value<String> note = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              DailyLifestyleRecordsCompanion.insert(
            accountUid: accountUid,
            dateKey: dateKey,
            waterMl: waterMl,
            steps: steps,
            mood: mood,
            note: note,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DailyLifestyleRecordsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $DailyLifestyleRecordsTable,
        DailyLifestyleRecord,
        $$DailyLifestyleRecordsTableFilterComposer,
        $$DailyLifestyleRecordsTableOrderingComposer,
        $$DailyLifestyleRecordsTableAnnotationComposer,
        $$DailyLifestyleRecordsTableCreateCompanionBuilder,
        $$DailyLifestyleRecordsTableUpdateCompanionBuilder,
        (
          DailyLifestyleRecord,
          BaseReferences<_$AppDatabase, $DailyLifestyleRecordsTable,
              DailyLifestyleRecord>
        ),
        DailyLifestyleRecord,
        PrefetchHooks Function()>;
typedef $$ActivityRecordsTableCreateCompanionBuilder = ActivityRecordsCompanion
    Function({
  required String id,
  Value<String> accountUid,
  required String name,
  required int minutes,
  required int calories,
  Value<double?> distanceKm,
  Value<String> note,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ActivityRecordsTableUpdateCompanionBuilder = ActivityRecordsCompanion
    Function({
  Value<String> id,
  Value<String> accountUid,
  Value<String> name,
  Value<int> minutes,
  Value<int> calories,
  Value<double?> distanceKm,
  Value<String> note,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$ActivityRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ActivityRecordsTable> {
  $$ActivityRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get minutes => $composableBuilder(
      column: $table.minutes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get calories => $composableBuilder(
      column: $table.calories, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get distanceKm => $composableBuilder(
      column: $table.distanceKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$ActivityRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ActivityRecordsTable> {
  $$ActivityRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get minutes => $composableBuilder(
      column: $table.minutes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get calories => $composableBuilder(
      column: $table.calories, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get distanceKm => $composableBuilder(
      column: $table.distanceKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$ActivityRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActivityRecordsTable> {
  $$ActivityRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);

  GeneratedColumn<int> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get distanceKm => $composableBuilder(
      column: $table.distanceKm, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ActivityRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ActivityRecordsTable,
    ActivityRecord,
    $$ActivityRecordsTableFilterComposer,
    $$ActivityRecordsTableOrderingComposer,
    $$ActivityRecordsTableAnnotationComposer,
    $$ActivityRecordsTableCreateCompanionBuilder,
    $$ActivityRecordsTableUpdateCompanionBuilder,
    (
      ActivityRecord,
      BaseReferences<_$AppDatabase, $ActivityRecordsTable, ActivityRecord>
    ),
    ActivityRecord,
    PrefetchHooks Function()> {
  $$ActivityRecordsTableTableManager(
      _$AppDatabase db, $ActivityRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivityRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivityRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivityRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> accountUid = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> minutes = const Value.absent(),
            Value<int> calories = const Value.absent(),
            Value<double?> distanceKm = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ActivityRecordsCompanion(
            id: id,
            accountUid: accountUid,
            name: name,
            minutes: minutes,
            calories: calories,
            distanceKm: distanceKm,
            note: note,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String> accountUid = const Value.absent(),
            required String name,
            required int minutes,
            required int calories,
            Value<double?> distanceKm = const Value.absent(),
            Value<String> note = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ActivityRecordsCompanion.insert(
            id: id,
            accountUid: accountUid,
            name: name,
            minutes: minutes,
            calories: calories,
            distanceKm: distanceKm,
            note: note,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ActivityRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ActivityRecordsTable,
    ActivityRecord,
    $$ActivityRecordsTableFilterComposer,
    $$ActivityRecordsTableOrderingComposer,
    $$ActivityRecordsTableAnnotationComposer,
    $$ActivityRecordsTableCreateCompanionBuilder,
    $$ActivityRecordsTableUpdateCompanionBuilder,
    (
      ActivityRecord,
      BaseReferences<_$AppDatabase, $ActivityRecordsTable, ActivityRecord>
    ),
    ActivityRecord,
    PrefetchHooks Function()>;
typedef $$FastRecordsTableCreateCompanionBuilder = FastRecordsCompanion
    Function({
  required String id,
  Value<String> accountUid,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  Value<int> goalHours,
  Value<int> rowid,
});
typedef $$FastRecordsTableUpdateCompanionBuilder = FastRecordsCompanion
    Function({
  Value<String> id,
  Value<String> accountUid,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<int> goalHours,
  Value<int> rowid,
});

class $$FastRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $FastRecordsTable> {
  $$FastRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get goalHours => $composableBuilder(
      column: $table.goalHours, builder: (column) => ColumnFilters(column));
}

class $$FastRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $FastRecordsTable> {
  $$FastRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get goalHours => $composableBuilder(
      column: $table.goalHours, builder: (column) => ColumnOrderings(column));
}

class $$FastRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FastRecordsTable> {
  $$FastRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get goalHours =>
      $composableBuilder(column: $table.goalHours, builder: (column) => column);
}

class $$FastRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FastRecordsTable,
    FastRecord,
    $$FastRecordsTableFilterComposer,
    $$FastRecordsTableOrderingComposer,
    $$FastRecordsTableAnnotationComposer,
    $$FastRecordsTableCreateCompanionBuilder,
    $$FastRecordsTableUpdateCompanionBuilder,
    (FastRecord, BaseReferences<_$AppDatabase, $FastRecordsTable, FastRecord>),
    FastRecord,
    PrefetchHooks Function()> {
  $$FastRecordsTableTableManager(_$AppDatabase db, $FastRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FastRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FastRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FastRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> accountUid = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<DateTime?> endedAt = const Value.absent(),
            Value<int> goalHours = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FastRecordsCompanion(
            id: id,
            accountUid: accountUid,
            startedAt: startedAt,
            endedAt: endedAt,
            goalHours: goalHours,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String> accountUid = const Value.absent(),
            required DateTime startedAt,
            Value<DateTime?> endedAt = const Value.absent(),
            Value<int> goalHours = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FastRecordsCompanion.insert(
            id: id,
            accountUid: accountUid,
            startedAt: startedAt,
            endedAt: endedAt,
            goalHours: goalHours,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FastRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FastRecordsTable,
    FastRecord,
    $$FastRecordsTableFilterComposer,
    $$FastRecordsTableOrderingComposer,
    $$FastRecordsTableAnnotationComposer,
    $$FastRecordsTableCreateCompanionBuilder,
    $$FastRecordsTableUpdateCompanionBuilder,
    (FastRecord, BaseReferences<_$AppDatabase, $FastRecordsTable, FastRecord>),
    FastRecord,
    PrefetchHooks Function()>;
typedef $$FavoriteRecipeRecordsTableCreateCompanionBuilder
    = FavoriteRecipeRecordsCompanion Function({
  Value<String> accountUid,
  required String recipeId,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$FavoriteRecipeRecordsTableUpdateCompanionBuilder
    = FavoriteRecipeRecordsCompanion Function({
  Value<String> accountUid,
  Value<String> recipeId,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$FavoriteRecipeRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteRecipeRecordsTable> {
  $$FavoriteRecipeRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recipeId => $composableBuilder(
      column: $table.recipeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$FavoriteRecipeRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteRecipeRecordsTable> {
  $$FavoriteRecipeRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recipeId => $composableBuilder(
      column: $table.recipeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$FavoriteRecipeRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteRecipeRecordsTable> {
  $$FavoriteRecipeRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => column);

  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FavoriteRecipeRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FavoriteRecipeRecordsTable,
    FavoriteRecipeRecord,
    $$FavoriteRecipeRecordsTableFilterComposer,
    $$FavoriteRecipeRecordsTableOrderingComposer,
    $$FavoriteRecipeRecordsTableAnnotationComposer,
    $$FavoriteRecipeRecordsTableCreateCompanionBuilder,
    $$FavoriteRecipeRecordsTableUpdateCompanionBuilder,
    (
      FavoriteRecipeRecord,
      BaseReferences<_$AppDatabase, $FavoriteRecipeRecordsTable,
          FavoriteRecipeRecord>
    ),
    FavoriteRecipeRecord,
    PrefetchHooks Function()> {
  $$FavoriteRecipeRecordsTableTableManager(
      _$AppDatabase db, $FavoriteRecipeRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteRecipeRecordsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteRecipeRecordsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteRecipeRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> accountUid = const Value.absent(),
            Value<String> recipeId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FavoriteRecipeRecordsCompanion(
            accountUid: accountUid,
            recipeId: recipeId,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> accountUid = const Value.absent(),
            required String recipeId,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              FavoriteRecipeRecordsCompanion.insert(
            accountUid: accountUid,
            recipeId: recipeId,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FavoriteRecipeRecordsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $FavoriteRecipeRecordsTable,
        FavoriteRecipeRecord,
        $$FavoriteRecipeRecordsTableFilterComposer,
        $$FavoriteRecipeRecordsTableOrderingComposer,
        $$FavoriteRecipeRecordsTableAnnotationComposer,
        $$FavoriteRecipeRecordsTableCreateCompanionBuilder,
        $$FavoriteRecipeRecordsTableUpdateCompanionBuilder,
        (
          FavoriteRecipeRecord,
          BaseReferences<_$AppDatabase, $FavoriteRecipeRecordsTable,
              FavoriteRecipeRecord>
        ),
        FavoriteRecipeRecord,
        PrefetchHooks Function()>;
typedef $$ShoppingItemRecordsTableCreateCompanionBuilder
    = ShoppingItemRecordsCompanion Function({
  Value<String> accountUid,
  required String item,
  Value<bool> checked,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ShoppingItemRecordsTableUpdateCompanionBuilder
    = ShoppingItemRecordsCompanion Function({
  Value<String> accountUid,
  Value<String> item,
  Value<bool> checked,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$ShoppingItemRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ShoppingItemRecordsTable> {
  $$ShoppingItemRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get item => $composableBuilder(
      column: $table.item, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get checked => $composableBuilder(
      column: $table.checked, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$ShoppingItemRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShoppingItemRecordsTable> {
  $$ShoppingItemRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get item => $composableBuilder(
      column: $table.item, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get checked => $composableBuilder(
      column: $table.checked, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$ShoppingItemRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShoppingItemRecordsTable> {
  $$ShoppingItemRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => column);

  GeneratedColumn<String> get item =>
      $composableBuilder(column: $table.item, builder: (column) => column);

  GeneratedColumn<bool> get checked =>
      $composableBuilder(column: $table.checked, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ShoppingItemRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ShoppingItemRecordsTable,
    ShoppingItemRecord,
    $$ShoppingItemRecordsTableFilterComposer,
    $$ShoppingItemRecordsTableOrderingComposer,
    $$ShoppingItemRecordsTableAnnotationComposer,
    $$ShoppingItemRecordsTableCreateCompanionBuilder,
    $$ShoppingItemRecordsTableUpdateCompanionBuilder,
    (
      ShoppingItemRecord,
      BaseReferences<_$AppDatabase, $ShoppingItemRecordsTable,
          ShoppingItemRecord>
    ),
    ShoppingItemRecord,
    PrefetchHooks Function()> {
  $$ShoppingItemRecordsTableTableManager(
      _$AppDatabase db, $ShoppingItemRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShoppingItemRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShoppingItemRecordsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShoppingItemRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> accountUid = const Value.absent(),
            Value<String> item = const Value.absent(),
            Value<bool> checked = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ShoppingItemRecordsCompanion(
            accountUid: accountUid,
            item: item,
            checked: checked,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> accountUid = const Value.absent(),
            required String item,
            Value<bool> checked = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ShoppingItemRecordsCompanion.insert(
            accountUid: accountUid,
            item: item,
            checked: checked,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ShoppingItemRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ShoppingItemRecordsTable,
    ShoppingItemRecord,
    $$ShoppingItemRecordsTableFilterComposer,
    $$ShoppingItemRecordsTableOrderingComposer,
    $$ShoppingItemRecordsTableAnnotationComposer,
    $$ShoppingItemRecordsTableCreateCompanionBuilder,
    $$ShoppingItemRecordsTableUpdateCompanionBuilder,
    (
      ShoppingItemRecord,
      BaseReferences<_$AppDatabase, $ShoppingItemRecordsTable,
          ShoppingItemRecord>
    ),
    ShoppingItemRecord,
    PrefetchHooks Function()>;
typedef $$RecipeCacheRecordsTableCreateCompanionBuilder
    = RecipeCacheRecordsCompanion Function({
  required String cacheKey,
  required String payloadJson,
  required int cachedAtMs,
  required int expiresAtMs,
  required int lastAccessedAtMs,
  Value<int> rowid,
});
typedef $$RecipeCacheRecordsTableUpdateCompanionBuilder
    = RecipeCacheRecordsCompanion Function({
  Value<String> cacheKey,
  Value<String> payloadJson,
  Value<int> cachedAtMs,
  Value<int> expiresAtMs,
  Value<int> lastAccessedAtMs,
  Value<int> rowid,
});

class $$RecipeCacheRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeCacheRecordsTable> {
  $$RecipeCacheRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cacheKey => $composableBuilder(
      column: $table.cacheKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cachedAtMs => $composableBuilder(
      column: $table.cachedAtMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastAccessedAtMs => $composableBuilder(
      column: $table.lastAccessedAtMs,
      builder: (column) => ColumnFilters(column));
}

class $$RecipeCacheRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeCacheRecordsTable> {
  $$RecipeCacheRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cacheKey => $composableBuilder(
      column: $table.cacheKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cachedAtMs => $composableBuilder(
      column: $table.cachedAtMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastAccessedAtMs => $composableBuilder(
      column: $table.lastAccessedAtMs,
      builder: (column) => ColumnOrderings(column));
}

class $$RecipeCacheRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeCacheRecordsTable> {
  $$RecipeCacheRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cacheKey =>
      $composableBuilder(column: $table.cacheKey, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<int> get cachedAtMs => $composableBuilder(
      column: $table.cachedAtMs, builder: (column) => column);

  GeneratedColumn<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => column);

  GeneratedColumn<int> get lastAccessedAtMs => $composableBuilder(
      column: $table.lastAccessedAtMs, builder: (column) => column);
}

class $$RecipeCacheRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecipeCacheRecordsTable,
    RecipeCacheRecord,
    $$RecipeCacheRecordsTableFilterComposer,
    $$RecipeCacheRecordsTableOrderingComposer,
    $$RecipeCacheRecordsTableAnnotationComposer,
    $$RecipeCacheRecordsTableCreateCompanionBuilder,
    $$RecipeCacheRecordsTableUpdateCompanionBuilder,
    (
      RecipeCacheRecord,
      BaseReferences<_$AppDatabase, $RecipeCacheRecordsTable, RecipeCacheRecord>
    ),
    RecipeCacheRecord,
    PrefetchHooks Function()> {
  $$RecipeCacheRecordsTableTableManager(
      _$AppDatabase db, $RecipeCacheRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeCacheRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeCacheRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeCacheRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> cacheKey = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> cachedAtMs = const Value.absent(),
            Value<int> expiresAtMs = const Value.absent(),
            Value<int> lastAccessedAtMs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecipeCacheRecordsCompanion(
            cacheKey: cacheKey,
            payloadJson: payloadJson,
            cachedAtMs: cachedAtMs,
            expiresAtMs: expiresAtMs,
            lastAccessedAtMs: lastAccessedAtMs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String cacheKey,
            required String payloadJson,
            required int cachedAtMs,
            required int expiresAtMs,
            required int lastAccessedAtMs,
            Value<int> rowid = const Value.absent(),
          }) =>
              RecipeCacheRecordsCompanion.insert(
            cacheKey: cacheKey,
            payloadJson: payloadJson,
            cachedAtMs: cachedAtMs,
            expiresAtMs: expiresAtMs,
            lastAccessedAtMs: lastAccessedAtMs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RecipeCacheRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RecipeCacheRecordsTable,
    RecipeCacheRecord,
    $$RecipeCacheRecordsTableFilterComposer,
    $$RecipeCacheRecordsTableOrderingComposer,
    $$RecipeCacheRecordsTableAnnotationComposer,
    $$RecipeCacheRecordsTableCreateCompanionBuilder,
    $$RecipeCacheRecordsTableUpdateCompanionBuilder,
    (
      RecipeCacheRecord,
      BaseReferences<_$AppDatabase, $RecipeCacheRecordsTable, RecipeCacheRecord>
    ),
    RecipeCacheRecord,
    PrefetchHooks Function()>;
typedef $$RecipeTranslationRecordsTableCreateCompanionBuilder
    = RecipeTranslationRecordsCompanion Function({
  required String recipeId,
  required String language,
  required String kind,
  required String payloadJson,
  required int updatedAtMs,
  Value<int> rowid,
});
typedef $$RecipeTranslationRecordsTableUpdateCompanionBuilder
    = RecipeTranslationRecordsCompanion Function({
  Value<String> recipeId,
  Value<String> language,
  Value<String> kind,
  Value<String> payloadJson,
  Value<int> updatedAtMs,
  Value<int> rowid,
});

class $$RecipeTranslationRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeTranslationRecordsTable> {
  $$RecipeTranslationRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get recipeId => $composableBuilder(
      column: $table.recipeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnFilters(column));
}

class $$RecipeTranslationRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeTranslationRecordsTable> {
  $$RecipeTranslationRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get recipeId => $composableBuilder(
      column: $table.recipeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnOrderings(column));
}

class $$RecipeTranslationRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeTranslationRecordsTable> {
  $$RecipeTranslationRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => column);
}

class $$RecipeTranslationRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecipeTranslationRecordsTable,
    RecipeTranslationRecord,
    $$RecipeTranslationRecordsTableFilterComposer,
    $$RecipeTranslationRecordsTableOrderingComposer,
    $$RecipeTranslationRecordsTableAnnotationComposer,
    $$RecipeTranslationRecordsTableCreateCompanionBuilder,
    $$RecipeTranslationRecordsTableUpdateCompanionBuilder,
    (
      RecipeTranslationRecord,
      BaseReferences<_$AppDatabase, $RecipeTranslationRecordsTable,
          RecipeTranslationRecord>
    ),
    RecipeTranslationRecord,
    PrefetchHooks Function()> {
  $$RecipeTranslationRecordsTableTableManager(
      _$AppDatabase db, $RecipeTranslationRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeTranslationRecordsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeTranslationRecordsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeTranslationRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> recipeId = const Value.absent(),
            Value<String> language = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecipeTranslationRecordsCompanion(
            recipeId: recipeId,
            language: language,
            kind: kind,
            payloadJson: payloadJson,
            updatedAtMs: updatedAtMs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String recipeId,
            required String language,
            required String kind,
            required String payloadJson,
            required int updatedAtMs,
            Value<int> rowid = const Value.absent(),
          }) =>
              RecipeTranslationRecordsCompanion.insert(
            recipeId: recipeId,
            language: language,
            kind: kind,
            payloadJson: payloadJson,
            updatedAtMs: updatedAtMs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RecipeTranslationRecordsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $RecipeTranslationRecordsTable,
        RecipeTranslationRecord,
        $$RecipeTranslationRecordsTableFilterComposer,
        $$RecipeTranslationRecordsTableOrderingComposer,
        $$RecipeTranslationRecordsTableAnnotationComposer,
        $$RecipeTranslationRecordsTableCreateCompanionBuilder,
        $$RecipeTranslationRecordsTableUpdateCompanionBuilder,
        (
          RecipeTranslationRecord,
          BaseReferences<_$AppDatabase, $RecipeTranslationRecordsTable,
              RecipeTranslationRecord>
        ),
        RecipeTranslationRecord,
        PrefetchHooks Function()>;
typedef $$SyncQueueRecordsTableCreateCompanionBuilder
    = SyncQueueRecordsCompanion Function({
  Value<int> id,
  Value<String> accountUid,
  required String entityType,
  required String entityId,
  required String operation,
  required String payloadJson,
  Value<int> attempts,
  Value<DateTime?> nextRetryAt,
  Value<String?> lastError,
  Value<String> status,
  required DateTime createdAt,
});
typedef $$SyncQueueRecordsTableUpdateCompanionBuilder
    = SyncQueueRecordsCompanion Function({
  Value<int> id,
  Value<String> accountUid,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> operation,
  Value<String> payloadJson,
  Value<int> attempts,
  Value<DateTime?> nextRetryAt,
  Value<String?> lastError,
  Value<String> status,
  Value<DateTime> createdAt,
});

class $$SyncQueueRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueRecordsTable> {
  $$SyncQueueRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get nextRetryAt => $composableBuilder(
      column: $table.nextRetryAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$SyncQueueRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueRecordsTable> {
  $$SyncQueueRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get nextRetryAt => $composableBuilder(
      column: $table.nextRetryAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$SyncQueueRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueRecordsTable> {
  $$SyncQueueRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountUid => $composableBuilder(
      column: $table.accountUid, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get nextRetryAt => $composableBuilder(
      column: $table.nextRetryAt, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQueueRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQueueRecordsTable,
    SyncQueueRecord,
    $$SyncQueueRecordsTableFilterComposer,
    $$SyncQueueRecordsTableOrderingComposer,
    $$SyncQueueRecordsTableAnnotationComposer,
    $$SyncQueueRecordsTableCreateCompanionBuilder,
    $$SyncQueueRecordsTableUpdateCompanionBuilder,
    (
      SyncQueueRecord,
      BaseReferences<_$AppDatabase, $SyncQueueRecordsTable, SyncQueueRecord>
    ),
    SyncQueueRecord,
    PrefetchHooks Function()> {
  $$SyncQueueRecordsTableTableManager(
      _$AppDatabase db, $SyncQueueRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> accountUid = const Value.absent(),
            Value<String> entityType = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<DateTime?> nextRetryAt = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              SyncQueueRecordsCompanion(
            id: id,
            accountUid: accountUid,
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payloadJson: payloadJson,
            attempts: attempts,
            nextRetryAt: nextRetryAt,
            lastError: lastError,
            status: status,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> accountUid = const Value.absent(),
            required String entityType,
            required String entityId,
            required String operation,
            required String payloadJson,
            Value<int> attempts = const Value.absent(),
            Value<DateTime?> nextRetryAt = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<String> status = const Value.absent(),
            required DateTime createdAt,
          }) =>
              SyncQueueRecordsCompanion.insert(
            id: id,
            accountUid: accountUid,
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payloadJson: payloadJson,
            attempts: attempts,
            nextRetryAt: nextRetryAt,
            lastError: lastError,
            status: status,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncQueueRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncQueueRecordsTable,
    SyncQueueRecord,
    $$SyncQueueRecordsTableFilterComposer,
    $$SyncQueueRecordsTableOrderingComposer,
    $$SyncQueueRecordsTableAnnotationComposer,
    $$SyncQueueRecordsTableCreateCompanionBuilder,
    $$SyncQueueRecordsTableUpdateCompanionBuilder,
    (
      SyncQueueRecord,
      BaseReferences<_$AppDatabase, $SyncQueueRecordsTable, SyncQueueRecord>
    ),
    SyncQueueRecord,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MealRecordsTableTableManager get mealRecords =>
      $$MealRecordsTableTableManager(_db, _db.mealRecords);
  $$WeightRecordsTableTableManager get weightRecords =>
      $$WeightRecordsTableTableManager(_db, _db.weightRecords);
  $$DailyLifestyleRecordsTableTableManager get dailyLifestyleRecords =>
      $$DailyLifestyleRecordsTableTableManager(_db, _db.dailyLifestyleRecords);
  $$ActivityRecordsTableTableManager get activityRecords =>
      $$ActivityRecordsTableTableManager(_db, _db.activityRecords);
  $$FastRecordsTableTableManager get fastRecords =>
      $$FastRecordsTableTableManager(_db, _db.fastRecords);
  $$FavoriteRecipeRecordsTableTableManager get favoriteRecipeRecords =>
      $$FavoriteRecipeRecordsTableTableManager(_db, _db.favoriteRecipeRecords);
  $$ShoppingItemRecordsTableTableManager get shoppingItemRecords =>
      $$ShoppingItemRecordsTableTableManager(_db, _db.shoppingItemRecords);
  $$RecipeCacheRecordsTableTableManager get recipeCacheRecords =>
      $$RecipeCacheRecordsTableTableManager(_db, _db.recipeCacheRecords);
  $$RecipeTranslationRecordsTableTableManager get recipeTranslationRecords =>
      $$RecipeTranslationRecordsTableTableManager(
          _db, _db.recipeTranslationRecords);
  $$SyncQueueRecordsTableTableManager get syncQueueRecords =>
      $$SyncQueueRecordsTableTableManager(_db, _db.syncQueueRecords);
}
