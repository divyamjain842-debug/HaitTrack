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
import 'package:habit_tracker_client/src/protocol/protocol.dart' as _i6c3nkst;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Reminder settings configured for an individual habit.
abstract class HabitReminder
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HabitReminder._({
    this.id,
    required this.habitId,
    required this.userId,
    required this.reminderTime,
    bool? isEnabled,
    this.daysOfWeek,
    this.message,
    required this.createdAt,
    required this.updatedAt,
  }) : isEnabled = isEnabled ?? true;

  factory HabitReminder({
    int? id,
    required int habitId,
    required _isc.UuidValue userId,
    required String reminderTime,
    bool? isEnabled,
    List<int>? daysOfWeek,
    String? message,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _HabitReminderImpl;

  factory HabitReminder.fromJson(Map<String, dynamic> jsonSerialization) {
    return HabitReminder(
      id: jsonSerialization['id'] as int?,
      habitId: jsonSerialization['habitId'] as int,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      reminderTime: jsonSerialization['reminderTime'] as String,
      isEnabled: jsonSerialization['isEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isEnabled']),
      daysOfWeek: jsonSerialization['daysOfWeek'] == null
          ? null
          : _i6c3nkst.Protocol().deserialize<List<int>>(
              jsonSerialization['daysOfWeek'],
            ),
      message: jsonSerialization['message'] as String?,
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

  /// Reminder time in HH:mm (24h) format.
  String reminderTime;

  /// Whether this reminder is enabled.
  bool isEnabled;

  /// Optional override weekdays (1=Mon .. 7=Sun).
  List<int>? daysOfWeek;

  /// Optional custom reminder message.
  String? message;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [HabitReminder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HabitReminder copyWith({
    int? id,
    int? habitId,
    _isc.UuidValue? userId,
    String? reminderTime,
    bool? isEnabled,
    List<int>? daysOfWeek = const _isc.$UndefinedList<int>(),
    String? message,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HabitReminder',
      if (id != null) 'id': id,
      'habitId': habitId,
      'userId': userId.toJson(),
      'reminderTime': reminderTime,
      'isEnabled': isEnabled,
      if (daysOfWeek != null) 'daysOfWeek': daysOfWeek?.toJson(),
      if (message != null) 'message': message,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HabitReminder',
      if (id != null) 'id': id,
      'habitId': habitId,
      'userId': userId.toJson(),
      'reminderTime': reminderTime,
      'isEnabled': isEnabled,
      if (daysOfWeek != null) 'daysOfWeek': daysOfWeek?.toJson(),
      if (message != null) 'message': message,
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

class _HabitReminderImpl extends HabitReminder {
  _HabitReminderImpl({
    int? id,
    required int habitId,
    required _isc.UuidValue userId,
    required String reminderTime,
    bool? isEnabled,
    List<int>? daysOfWeek,
    String? message,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         habitId: habitId,
         userId: userId,
         reminderTime: reminderTime,
         isEnabled: isEnabled,
         daysOfWeek: daysOfWeek,
         message: message,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HabitReminder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HabitReminder copyWith({
    Object? id = _Undefined,
    int? habitId,
    _isc.UuidValue? userId,
    String? reminderTime,
    bool? isEnabled,
    List<int>? daysOfWeek = const _isc.$UndefinedList<int>(),
    Object? message = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HabitReminder(
      id: id is int? ? id : this.id,
      habitId: habitId ?? this.habitId,
      userId: userId ?? this.userId,
      reminderTime: reminderTime ?? this.reminderTime,
      isEnabled: isEnabled ?? this.isEnabled,
      daysOfWeek: daysOfWeek is _isc.UndefinedSentinel
          ? this.daysOfWeek?.map((e0) => e0).toList()
          : daysOfWeek,
      message: message is String? ? message : this.message,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
