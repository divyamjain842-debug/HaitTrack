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

/// Recent habit completion activity entry shown on the dashboard.
abstract class ActivityItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActivityItem._({
    required this.habitId,
    required this.habitName,
    required this.habitColorHex,
    required this.completedDate,
    required this.completedCount,
    required this.targetCount,
    this.note,
    required this.updatedAt,
  });

  factory ActivityItem({
    required int habitId,
    required String habitName,
    required String habitColorHex,
    required String completedDate,
    required int completedCount,
    required int targetCount,
    String? note,
    required DateTime updatedAt,
  }) = _ActivityItemImpl;

  factory ActivityItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActivityItem(
      habitId: jsonSerialization['habitId'] as int,
      habitName: jsonSerialization['habitName'] as String,
      habitColorHex: jsonSerialization['habitColorHex'] as String,
      completedDate: jsonSerialization['completedDate'] as String,
      completedCount: jsonSerialization['completedCount'] as int,
      targetCount: jsonSerialization['targetCount'] as int,
      note: jsonSerialization['note'] as String?,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int habitId;

  String habitName;

  String habitColorHex;

  String completedDate;

  int completedCount;

  int targetCount;

  String? note;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ActivityItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActivityItem copyWith({
    int? habitId,
    String? habitName,
    String? habitColorHex,
    String? completedDate,
    int? completedCount,
    int? targetCount,
    String? note,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActivityItem',
      'habitId': habitId,
      'habitName': habitName,
      'habitColorHex': habitColorHex,
      'completedDate': completedDate,
      'completedCount': completedCount,
      'targetCount': targetCount,
      if (note != null) 'note': note,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActivityItem',
      'habitId': habitId,
      'habitName': habitName,
      'habitColorHex': habitColorHex,
      'completedDate': completedDate,
      'completedCount': completedCount,
      'targetCount': targetCount,
      if (note != null) 'note': note,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActivityItemImpl extends ActivityItem {
  _ActivityItemImpl({
    required int habitId,
    required String habitName,
    required String habitColorHex,
    required String completedDate,
    required int completedCount,
    required int targetCount,
    String? note,
    required DateTime updatedAt,
  }) : super._(
         habitId: habitId,
         habitName: habitName,
         habitColorHex: habitColorHex,
         completedDate: completedDate,
         completedCount: completedCount,
         targetCount: targetCount,
         note: note,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ActivityItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActivityItem copyWith({
    int? habitId,
    String? habitName,
    String? habitColorHex,
    String? completedDate,
    int? completedCount,
    int? targetCount,
    Object? note = _Undefined,
    DateTime? updatedAt,
  }) {
    return ActivityItem(
      habitId: habitId ?? this.habitId,
      habitName: habitName ?? this.habitName,
      habitColorHex: habitColorHex ?? this.habitColorHex,
      completedDate: completedDate ?? this.completedDate,
      completedCount: completedCount ?? this.completedCount,
      targetCount: targetCount ?? this.targetCount,
      note: note is String? ? note : this.note,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
