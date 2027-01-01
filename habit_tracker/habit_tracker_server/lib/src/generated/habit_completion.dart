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
import 'package:serverpod/serverpod.dart' as _is;

/// Daily completion record uniquely associated with a habit and calendar date.
abstract class HabitCompletion
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HabitCompletion._({
    this.id,
    required this.habitId,
    required this.userId,
    required this.completedDate,
    int? completedCount,
    bool? isCompleted,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  }) : completedCount = completedCount ?? 1,
       isCompleted = isCompleted ?? true;

  factory HabitCompletion({
    int? id,
    required int habitId,
    required _is.UuidValue userId,
    required String completedDate,
    int? completedCount,
    bool? isCompleted,
    String? note,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _HabitCompletionImpl;

  factory HabitCompletion.fromJson(Map<String, dynamic> jsonSerialization) {
    return HabitCompletion(
      id: jsonSerialization['id'] as int?,
      habitId: jsonSerialization['habitId'] as int,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      completedDate: jsonSerialization['completedDate'] as String,
      completedCount: jsonSerialization['completedCount'] as int?,
      isCompleted: jsonSerialization['isCompleted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCompleted']),
      note: jsonSerialization['note'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = HabitCompletionTable();

  static const db = HabitCompletionRepository._();

  @override
  int? id;

  /// Parent habit ID.
  int habitId;

  /// Owner AuthUser UUID.
  _is.UuidValue userId;

  /// Calendar date in YYYY-MM-DD format.
  String completedDate;

  /// Progress count recorded on this date.
  int completedCount;

  /// Whether the daily target count has been reached.
  bool isCompleted;

  /// Optional daily reflection or note.
  String? note;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HabitCompletion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HabitCompletion copyWith({
    int? id,
    int? habitId,
    _is.UuidValue? userId,
    String? completedDate,
    int? completedCount,
    bool? isCompleted,
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HabitCompletion',
      if (id != null) 'id': id,
      'habitId': habitId,
      'userId': userId.toJson(),
      'completedDate': completedDate,
      'completedCount': completedCount,
      'isCompleted': isCompleted,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HabitCompletion',
      if (id != null) 'id': id,
      'habitId': habitId,
      'userId': userId.toJson(),
      'completedDate': completedDate,
      'completedCount': completedCount,
      'isCompleted': isCompleted,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static HabitCompletionInclude include() {
    return HabitCompletionInclude._();
  }

  static HabitCompletionIncludeList includeList({
    _is.WhereExpressionBuilder<HabitCompletionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HabitCompletionTable>? orderBy,
    _is.OrderByListBuilder<HabitCompletionTable>? orderByList,
    HabitCompletionInclude? include,
  }) {
    return HabitCompletionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HabitCompletion.t),
      orderByList: orderByList?.call(HabitCompletion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HabitCompletionImpl extends HabitCompletion {
  _HabitCompletionImpl({
    int? id,
    required int habitId,
    required _is.UuidValue userId,
    required String completedDate,
    int? completedCount,
    bool? isCompleted,
    String? note,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         habitId: habitId,
         userId: userId,
         completedDate: completedDate,
         completedCount: completedCount,
         isCompleted: isCompleted,
         note: note,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HabitCompletion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HabitCompletion copyWith({
    Object? id = _Undefined,
    int? habitId,
    _is.UuidValue? userId,
    String? completedDate,
    int? completedCount,
    bool? isCompleted,
    Object? note = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HabitCompletion(
      id: id is int? ? id : this.id,
      habitId: habitId ?? this.habitId,
      userId: userId ?? this.userId,
      completedDate: completedDate ?? this.completedDate,
      completedCount: completedCount ?? this.completedCount,
      isCompleted: isCompleted ?? this.isCompleted,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class HabitCompletionUpdateTable extends _is.UpdateTable<HabitCompletionTable> {
  HabitCompletionUpdateTable(super.table);

  _is.ColumnValue<int, int> habitId(int value) => _is.ColumnValue(
    table.habitId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> completedDate(String value) =>
      _is.ColumnValue(
        table.completedDate,
        value,
      );

  _is.ColumnValue<int, int> completedCount(int value) => _is.ColumnValue(
    table.completedCount,
    value,
  );

  _is.ColumnValue<bool, bool> isCompleted(bool value) => _is.ColumnValue(
    table.isCompleted,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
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

class HabitCompletionTable extends _is.Table<int?> {
  HabitCompletionTable({super.tableRelation})
    : super(tableName: 'habit_completion') {
    updateTable = HabitCompletionUpdateTable(this);
    habitId = _is.ColumnInt(
      'habitId',
      this,
    );
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    completedDate = _is.ColumnString(
      'completedDate',
      this,
    );
    completedCount = _is.ColumnInt(
      'completedCount',
      this,
      hasDefault: true,
    );
    isCompleted = _is.ColumnBool(
      'isCompleted',
      this,
      hasDefault: true,
    );
    note = _is.ColumnString(
      'note',
      this,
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

  late final HabitCompletionUpdateTable updateTable;

  /// Parent habit ID.
  late final _is.ColumnInt habitId;

  /// Owner AuthUser UUID.
  late final _is.ColumnUuid userId;

  /// Calendar date in YYYY-MM-DD format.
  late final _is.ColumnString completedDate;

  /// Progress count recorded on this date.
  late final _is.ColumnInt completedCount;

  /// Whether the daily target count has been reached.
  late final _is.ColumnBool isCompleted;

  /// Optional daily reflection or note.
  late final _is.ColumnString note;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    habitId,
    userId,
    completedDate,
    completedCount,
    isCompleted,
    note,
    createdAt,
    updatedAt,
  ];
}

class HabitCompletionInclude extends _is.IncludeObject {
  HabitCompletionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HabitCompletion.t;
}

class HabitCompletionIncludeList extends _is.IncludeList {
  HabitCompletionIncludeList._({
    _is.WhereExpressionBuilder<HabitCompletionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HabitCompletion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HabitCompletion.t;
}

class HabitCompletionRepository {
  const HabitCompletionRepository._();

  /// Returns a list of [HabitCompletion]s matching the given query parameters.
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
  Future<List<HabitCompletion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HabitCompletionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HabitCompletionTable>? orderBy,
    _is.OrderByListBuilder<HabitCompletionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HabitCompletion>(
      where: where?.call(HabitCompletion.t),
      orderBy: orderBy?.call(HabitCompletion.t),
      orderByList: orderByList?.call(HabitCompletion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HabitCompletion]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HabitCompletion.t`.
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
  _ida.Stream<List<HabitCompletion>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HabitCompletionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HabitCompletionTable>? orderBy,
    _is.OrderByListBuilder<HabitCompletionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HabitCompletion>(
      where: where?.call(HabitCompletion.t),
      orderBy: orderBy?.call(HabitCompletion.t),
      orderByList: orderByList?.call(HabitCompletion.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HabitCompletion] matching the given query parameters.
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
  Future<HabitCompletion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HabitCompletionTable>? where,
    int? offset,
    _is.OrderByBuilder<HabitCompletionTable>? orderBy,
    _is.OrderByListBuilder<HabitCompletionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HabitCompletion>(
      where: where?.call(HabitCompletion.t),
      orderBy: orderBy?.call(HabitCompletion.t),
      orderByList: orderByList?.call(HabitCompletion.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HabitCompletion] by its [id] or null if no such row exists.
  Future<HabitCompletion?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HabitCompletion>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HabitCompletion]s in the list and returns the inserted rows.
  ///
  /// The returned [HabitCompletion]s will have their `id` fields set.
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
  Future<List<HabitCompletion>> insert(
    _is.DatabaseSession session,
    List<HabitCompletion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HabitCompletion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HabitCompletion] and returns the inserted row.
  ///
  /// The returned [HabitCompletion] will have its `id` field set.
  Future<HabitCompletion> insertRow(
    _is.DatabaseSession session,
    HabitCompletion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HabitCompletion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HabitCompletion]s in the list and returns the resulting rows.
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
  /// The returned [HabitCompletion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HabitCompletion>> upsert(
    _is.DatabaseSession session,
    List<HabitCompletion> rows, {
    required _is.ColumnSelections<HabitCompletionTable> conflictColumns,
    _is.ColumnSelections<HabitCompletionTable>? updateColumns,
    _is.WhereExpressionBuilder<HabitCompletionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HabitCompletion>(
      rows,
      conflictColumns: conflictColumns(HabitCompletion.t),
      updateColumns: updateColumns?.call(HabitCompletion.t),
      updateWhere: updateWhere?.call(HabitCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HabitCompletion] and returns the resulting row.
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
  /// The returned [HabitCompletion] will have its `id` field set.
  Future<HabitCompletion?> upsertRow(
    _is.DatabaseSession session,
    HabitCompletion row, {
    required _is.ColumnSelections<HabitCompletionTable> conflictColumns,
    _is.ColumnSelections<HabitCompletionTable>? updateColumns,
    _is.WhereExpressionBuilder<HabitCompletionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HabitCompletion>(
      row,
      conflictColumns: conflictColumns(HabitCompletion.t),
      updateColumns: updateColumns?.call(HabitCompletion.t),
      updateWhere: updateWhere?.call(HabitCompletion.t),
      transaction: transaction,
    );
  }

  /// Updates all [HabitCompletion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HabitCompletion>> update(
    _is.DatabaseSession session,
    List<HabitCompletion> rows, {
    _is.ColumnSelections<HabitCompletionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HabitCompletion>(
      rows,
      columns: columns?.call(HabitCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HabitCompletion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HabitCompletion> updateRow(
    _is.DatabaseSession session,
    HabitCompletion row, {
    _is.ColumnSelections<HabitCompletionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HabitCompletion>(
      row,
      columns: columns?.call(HabitCompletion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HabitCompletion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HabitCompletion?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HabitCompletionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HabitCompletion>(
      id,
      columnValues: columnValues(HabitCompletion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HabitCompletion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HabitCompletion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HabitCompletionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<HabitCompletionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HabitCompletionTable>? orderBy,
    _is.OrderByListBuilder<HabitCompletionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HabitCompletion>(
      columnValues: columnValues(HabitCompletion.t.updateTable),
      where: where(HabitCompletion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HabitCompletion.t),
      orderByList: orderByList?.call(HabitCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HabitCompletion]s in the list and returns the deleted rows.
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
  Future<List<HabitCompletion>> delete(
    _is.DatabaseSession session,
    List<HabitCompletion> rows, {
    _is.OrderByBuilder<HabitCompletionTable>? orderBy,
    _is.OrderByListBuilder<HabitCompletionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HabitCompletion>(
      rows,
      orderBy: orderBy?.call(HabitCompletion.t),
      orderByList: orderByList?.call(HabitCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HabitCompletion].
  Future<HabitCompletion> deleteRow(
    _is.DatabaseSession session,
    HabitCompletion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HabitCompletion>(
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
  Future<List<HabitCompletion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HabitCompletionTable> where,
    _is.OrderByBuilder<HabitCompletionTable>? orderBy,
    _is.OrderByListBuilder<HabitCompletionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HabitCompletion>(
      where: where(HabitCompletion.t),
      orderBy: orderBy?.call(HabitCompletion.t),
      orderByList: orderByList?.call(HabitCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HabitCompletionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HabitCompletion>(
      where: where?.call(HabitCompletion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HabitCompletion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HabitCompletionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HabitCompletion>(
      where: where(HabitCompletion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
