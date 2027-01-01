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

/// Completion summary for one day inside a weekly chart or trend.
abstract class WeeklyDayPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WeeklyDayPoint._({
    required this.date,
    required this.weekdayLabel,
    required this.scheduledCount,
    required this.completedCount,
    required this.completionPercentage,
  });

  factory WeeklyDayPoint({
    required String date,
    required String weekdayLabel,
    required int scheduledCount,
    required int completedCount,
    required double completionPercentage,
  }) = _WeeklyDayPointImpl;

  factory WeeklyDayPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return WeeklyDayPoint(
      date: jsonSerialization['date'] as String,
      weekdayLabel: jsonSerialization['weekdayLabel'] as String,
      scheduledCount: jsonSerialization['scheduledCount'] as int,
      completedCount: jsonSerialization['completedCount'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
    );
  }

  String date;

  String weekdayLabel;

  int scheduledCount;

  int completedCount;

  double completionPercentage;

  /// Returns a shallow copy of this [WeeklyDayPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WeeklyDayPoint copyWith({
    String? date,
    String? weekdayLabel,
    int? scheduledCount,
    int? completedCount,
    double? completionPercentage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WeeklyDayPoint',
      'date': date,
      'weekdayLabel': weekdayLabel,
      'scheduledCount': scheduledCount,
      'completedCount': completedCount,
      'completionPercentage': completionPercentage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WeeklyDayPoint',
      'date': date,
      'weekdayLabel': weekdayLabel,
      'scheduledCount': scheduledCount,
      'completedCount': completedCount,
      'completionPercentage': completionPercentage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WeeklyDayPointImpl extends WeeklyDayPoint {
  _WeeklyDayPointImpl({
    required String date,
    required String weekdayLabel,
    required int scheduledCount,
    required int completedCount,
    required double completionPercentage,
  }) : super._(
         date: date,
         weekdayLabel: weekdayLabel,
         scheduledCount: scheduledCount,
         completedCount: completedCount,
         completionPercentage: completionPercentage,
       );

  /// Returns a shallow copy of this [WeeklyDayPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WeeklyDayPoint copyWith({
    String? date,
    String? weekdayLabel,
    int? scheduledCount,
    int? completedCount,
    double? completionPercentage,
  }) {
    return WeeklyDayPoint(
      date: date ?? this.date,
      weekdayLabel: weekdayLabel ?? this.weekdayLabel,
      scheduledCount: scheduledCount ?? this.scheduledCount,
      completedCount: completedCount ?? this.completedCount,
      completionPercentage: completionPercentage ?? this.completionPercentage,
    );
  }
}
