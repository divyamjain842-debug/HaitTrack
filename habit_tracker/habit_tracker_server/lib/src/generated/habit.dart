/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:habit_tracker_server/src/generated/protocol.dart' as _i0avg41n;
import 'package:serverpod/serverpod.dart' as _is;

/// A tracked habit configured by a user.
abstract class Habit implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Habit._({
    this.id,
    required this.userId,
    required this.name,
    this.description,
    required this.category,
    required this.frequencyType,
    this.selectedWeekdays,
    int? weeklyTargetCount,
    int? targetCount,
    this.unitLabel,
    required this.startDate,
    required this.colorHex,
    String? iconName,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
  }) : weeklyTargetCount = weeklyTargetCount ?? 1,
       targetCount = targetCount ?? 1,
       iconName = iconName ?? 'check_circle',
       isActive = isActive ?? true;

  factory Habit({
    int? id,
    required _is.UuidValue userId,
    required String name,
    String? description,
    required String category,
    required String frequencyType,
    List<int>? selectedWeekdays,
    int? weeklyTargetCount,
    int? targetCount,
    String? unitLabel,
    required String startDate,
    required String colorHex,
    String? iconName,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _HabitImpl;

  factory Habit.fromJson(Map<String, dynamic> jsonSerialization) {
    return Habit(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      category: jsonSerialization['category'] as String,
      frequencyType: jsonSerialization['frequencyType'] as String,
      selectedWeekdays: jsonSerialization['selectedWeekdays'] == null
          ? null
          : _i0avg41n.Protocol().deserialize<List<int>>(
              jsonSerialization['selectedWeekdays'],
            ),
      weeklyTargetCount: jsonSerialization['weeklyTargetCount'] as int?,
      targetCount: jsonSerialization['targetCount'] as int?,
      unitLabel: jsonSerialization['unitLabel'] as String?,
      startDate: jsonSerialization['startDate'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      iconName: jsonSerialization['iconName'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = HabitTable();

  static const db = HabitRepository._();

  @override
  int? id;

  /// Owner AuthUser UUID.
  _is.UuidValue userId;

  /// Habit title.
  String name;

  /// Optional description or motivation.
  String? description;

  /// Category (Health, Fitness, Education, Productivity, Personal Development, Lifestyle, Other).
  String category;

  /// Frequency type: daily, weekly, weekdays, custom_weekly.
  String frequencyType;

  /// Selected weekdays (1=Mon .. 7=Sun) when frequencyType is weekdays.
  List<int>? selectedWeekdays;

  /// Target completions per week (for weekly / custom_weekly).
  int weeklyTargetCount;

  /// Target completion count per scheduled day.
  int targetCount;

  /// Optional unit label (e.g. glasses, mins, pages).
  String? unitLabel;

  /// Start date in YYYY-MM-DD format.
  String startDate;

  /// Hex color string (e.g. #2E7D32).
  String colorHex;

  /// Icon key name.
  String iconName;

  /// Whether the habit is currently active.
  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Habit]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Habit copyWith({
    int? id,
    _is.UuidValue? userId,
    String? name,
    String? description,
    String? category,
    String? frequencyType,
    List<int>? selectedWeekdays = const _is.$UndefinedList<int>(),
    int? weeklyTargetCount,
    int? targetCount,
    String? unitLabel,
    String? startDate,
    String? colorHex,
    String? iconName,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Habit',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      if (description != null) 'description': description,
      'category': category,
      'frequencyType': frequencyType,
      if (selectedWeekdays != null)
        'selectedWeekdays': selectedWeekdays?.toJson(),
      'weeklyTargetCount': weeklyTargetCount,
      'targetCount': targetCount,
      if (unitLabel != null) 'unitLabel': unitLabel,
      'startDate': startDate,
      'colorHex': colorHex,
      'iconName': iconName,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Habit',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      if (description != null) 'description': description,
      'category': category,
      'frequencyType': frequencyType,
      if (selectedWeekdays != null)
        'selectedWeekdays': selectedWeekdays?.toJson(),
      'weeklyTargetCount': weeklyTargetCount,
      'targetCount': targetCount,
      if (unitLabel != null) 'unitLabel': unitLabel,
      'startDate': startDate,
      'colorHex': colorHex,
      'iconName': iconName,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static HabitInclude include() {
    return HabitInclude._();
  }

  static HabitIncludeList includeList({
    _is.WhereExpressionBuilder<HabitTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HabitTable>? orderBy,
    _is.OrderByListBuilder<HabitTable>? orderByList,
    HabitInclude? include,
  }) {
    return HabitIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Habit.t),
      orderByList: orderByList?.call(Habit.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HabitImpl extends Habit {
  _HabitImpl({
    int? id,
    required _is.UuidValue userId,
    required String name,
    String? description,
    required String category,
    required String frequencyType,
    List<int>? selectedWeekdays,
    int? weeklyTargetCount,
    int? targetCount,
    String? unitLabel,
    required String startDate,
    required String colorHex,
    String? iconName,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         description: description,
         category: category,
         frequencyType: frequencyType,
         selectedWeekdays: selectedWeekdays,
         weeklyTargetCount: weeklyTargetCount,
         targetCount: targetCount,
         unitLabel: unitLabel,
         startDate: startDate,
         colorHex: colorHex,
         iconName: iconName,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Habit]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Habit copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    String? name,
    Object? description = _Undefined,
    String? category,
    String? frequencyType,
    List<int>? selectedWeekdays = const _is.$UndefinedList<int>(),
    int? weeklyTargetCount,
    int? targetCount,
    Object? unitLabel = _Undefined,
    String? startDate,
    String? colorHex,
    String? iconName,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Habit(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      category: category ?? this.category,
      frequencyType: frequencyType ?? this.frequencyType,
      selectedWeekdays: selectedWeekdays is _is.UndefinedSentinel
          ? this.selectedWeekdays?.map((e0) => e0).toList()
          : selectedWeekdays,
      weeklyTargetCount: weeklyTargetCount ?? this.weeklyTargetCount,
      targetCount: targetCount ?? this.targetCount,
      unitLabel: unitLabel is String? ? unitLabel : this.unitLabel,
      startDate: startDate ?? this.startDate,
      colorHex: colorHex ?? this.colorHex,
      iconName: iconName ?? this.iconName,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class HabitUpdateTable extends _is.UpdateTable<HabitTable> {
  HabitUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> frequencyType(String value) =>
      _is.ColumnValue(
        table.frequencyType,
        value,
      );

  _is.ColumnValue<List<int>, List<int>> selectedWeekdays(List<int>? value) =>
      _is.ColumnValue(
        table.selectedWeekdays,
        value,
      );

  _is.ColumnValue<int, int> weeklyTargetCount(int value) => _is.ColumnValue(
    table.weeklyTargetCount,
    value,
  );

  _is.ColumnValue<int, int> targetCount(int value) => _is.ColumnValue(
    table.targetCount,
    value,
  );

  _is.ColumnValue<String, String> unitLabel(String? value) => _is.ColumnValue(
    table.unitLabel,
    value,
  );

  _is.ColumnValue<String, String> startDate(String value) => _is.ColumnValue(
    table.startDate,
    value,
  );

  _is.ColumnValue<String, String> colorHex(String value) => _is.ColumnValue(
    table.colorHex,
    value,
  );

  _is.ColumnValue<String, String> iconName(String value) => _is.ColumnValue(
    table.iconName,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class HabitTable extends _is.Table<int?> {
  HabitTable({super.tableRelation}) : super(tableName: 'habit') {
    updateTable = HabitUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    frequencyType = _is.ColumnString(
      'frequencyType',
      this,
    );
    selectedWeekdays = _is.ColumnSerializable<List<int>>(
      'selectedWeekdays',
      this,
    );
    weeklyTargetCount = _is.ColumnInt(
      'weeklyTargetCount',
      this,
      hasDefault: true,
    );
    targetCount = _is.ColumnInt(
      'targetCount',
      this,
      hasDefault: true,
    );
    unitLabel = _is.ColumnString(
      'unitLabel',
      this,
    );
    startDate = _is.ColumnString(
      'startDate',
      this,
    );
    colorHex = _is.ColumnString(
      'colorHex',
      this,
    );
    iconName = _is.ColumnString(
      'iconName',
      this,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final HabitUpdateTable updateTable;

  /// Owner AuthUser UUID.
  late final _is.ColumnUuid userId;

  /// Habit title.
  late final _is.ColumnString name;

  /// Optional description or motivation.
  late final _is.ColumnString description;

  /// Category (Health, Fitness, Education, Productivity, Personal Development, Lifestyle, Other).
  late final _is.ColumnString category;

  /// Frequency type: daily, weekly, weekdays, custom_weekly.
  late final _is.ColumnString frequencyType;

  /// Selected weekdays (1=Mon .. 7=Sun) when frequencyType is weekdays.
  late final _is.ColumnSerializable<List<int>> selectedWeekdays;

  /// Target completions per week (for weekly / custom_weekly).
  late final _is.ColumnInt weeklyTargetCount;

  /// Target completion count per scheduled day.
  late final _is.ColumnInt targetCount;

  /// Optional unit label (e.g. glasses, mins, pages).
  late final _is.ColumnString unitLabel;

  /// Start date in YYYY-MM-DD format.
  late final _is.ColumnString startDate;

  /// Hex color string (e.g. #2E7D32).
  late final _is.ColumnString colorHex;

  /// Icon key name.
  late final _is.ColumnString iconName;

  /// Whether the habit is currently active.
  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    name,
    description,
    category,
    frequencyType,
    selectedWeekdays,
    weeklyTargetCount,
    targetCount,
    unitLabel,
    startDate,
    colorHex,
    iconName,
    isActive,
    createdAt,
    updatedAt,
  ];
}

class HabitInclude extends _is.IncludeObject {
  HabitInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Habit.t;
}

class HabitIncludeList extends _is.IncludeList {
  HabitIncludeList._({
    _is.WhereExpressionBuilder<HabitTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Habit.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Habit.t;
}

class HabitRepository {
  const HabitRepository._();

  /// Returns a list of [Habit]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Habit>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HabitTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HabitTable>? orderBy,
    _is.OrderByListBuilder<HabitTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Habit>(
      where: where?.call(Habit.t),
      orderBy: orderBy?.call(Habit.t),
      orderByList: orderByList?.call(Habit.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Habit]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Habit.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Habit>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HabitTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HabitTable>? orderBy,
    _is.OrderByListBuilder<HabitTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Habit>(
      where: where?.call(Habit.t),
      orderBy: orderBy?.call(Habit.t),
      orderByList: orderByList?.call(Habit.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Habit] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Habit?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HabitTable>? where,
    int? offset,
    _is.OrderByBuilder<HabitTable>? orderBy,
    _is.OrderByListBuilder<HabitTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Habit>(
      where: where?.call(Habit.t),
      orderBy: orderBy?.call(Habit.t),
      orderByList: orderByList?.call(Habit.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Habit] by its [id] or null if no such row exists.
  Future<Habit?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Habit>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Habit]s in the list and returns the inserted rows.
  ///
  /// The returned [Habit]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Habit>> insert(
    _is.DatabaseSession session,
    List<Habit> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Habit>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Habit] and returns the inserted row.
  ///
  /// The returned [Habit] will have its `id` field set.
  Future<Habit> insertRow(
    _is.DatabaseSession session,
    Habit row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Habit>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Habit]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Habit]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Habit>> upsert(
    _is.DatabaseSession session,
    List<Habit> rows, {
    required _is.ColumnSelections<HabitTable> conflictColumns,
    _is.ColumnSelections<HabitTable>? updateColumns,
    _is.WhereExpressionBuilder<HabitTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Habit>(
      rows,
      conflictColumns: conflictColumns(Habit.t),
      updateColumns: updateColumns?.call(Habit.t),
      updateWhere: updateWhere?.call(Habit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Habit] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Habit] will have its `id` field set.
  Future<Habit?> upsertRow(
    _is.DatabaseSession session,
    Habit row, {
    required _is.ColumnSelections<HabitTable> conflictColumns,
    _is.ColumnSelections<HabitTable>? updateColumns,
    _is.WhereExpressionBuilder<HabitTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Habit>(
      row,
      conflictColumns: conflictColumns(Habit.t),
      updateColumns: updateColumns?.call(Habit.t),
      updateWhere: updateWhere?.call(Habit.t),
      transaction: transaction,
    );
  }

  /// Updates all [Habit]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Habit>> update(
    _is.DatabaseSession session,
    List<Habit> rows, {
    _is.ColumnSelections<HabitTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Habit>(
      rows,
      columns: columns?.call(Habit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Habit]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Habit> updateRow(
    _is.DatabaseSession session,
    Habit row, {
    _is.ColumnSelections<HabitTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Habit>(
      row,
      columns: columns?.call(Habit.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Habit] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Habit?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HabitUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Habit>(
      id,
      columnValues: columnValues(Habit.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Habit]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Habit>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HabitUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HabitTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HabitTable>? orderBy,
    _is.OrderByListBuilder<HabitTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Habit>(
      columnValues: columnValues(Habit.t.updateTable),
      where: where(Habit.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Habit.t),
      orderByList: orderByList?.call(Habit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Habit]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Habit>> delete(
    _is.DatabaseSession session,
    List<Habit> rows, {
    _is.OrderByBuilder<HabitTable>? orderBy,
    _is.OrderByListBuilder<HabitTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Habit>(
      rows,
      orderBy: orderBy?.call(Habit.t),
      orderByList: orderByList?.call(Habit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Habit].
  Future<Habit> deleteRow(
    _is.DatabaseSession session,
    Habit row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Habit>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Habit>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HabitTable> where,
    _is.OrderByBuilder<HabitTable>? orderBy,
    _is.OrderByListBuilder<HabitTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Habit>(
      where: where(Habit.t),
      orderBy: orderBy?.call(Habit.t),
      orderByList: orderByList?.call(Habit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HabitTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Habit>(
      where: where?.call(Habit.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Habit] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HabitTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Habit>(
      where: where(Habit.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
