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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Daily completion record uniquely associated with a habit and calendar date.
abstract class HabitCompletion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue userId,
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
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      completedDate: jsonSerialization['completedDate'] as String,
      completedCount: jsonSerialization['completedCount'] as int?,
      isCompleted: jsonSerialization['isCompleted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCompleted']),
      note: jsonSerialization['note'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Parent habit ID.
  int habitId;

  /// Owner AuthUser UUID.
  _isc.UuidValue userId;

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

  /// Returns a shallow copy of this [HabitCompletion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HabitCompletion copyWith({
    int? id,
    int? habitId,
    _isc.UuidValue? userId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HabitCompletionImpl extends HabitCompletion {
  _HabitCompletionImpl({
    int? id,
    required int habitId,
    required _isc.UuidValue userId,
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
  @_isc.useResult
  @override
  HabitCompletion copyWith({
    Object? id = _Undefined,
    int? habitId,
    _isc.UuidValue? userId,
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
