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
import 'habit_period_summary.dart' as _img2wpr8;
import 'weekly_day_point.dart' as _iiaq8h8d;

/// Weekly progress summary with daily breakdown and per-habit progress.
abstract class WeeklyProgressSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WeeklyProgressSummary._({
    required this.weekStartDate,
    required this.weekEndDate,
    required this.totalScheduled,
    required this.totalCompleted,
    required this.completionPercentage,
    required this.days,
    required this.habitSummaries,
  });

  factory WeeklyProgressSummary({
    required String weekStartDate,
    required String weekEndDate,
    required int totalScheduled,
    required int totalCompleted,
    required double completionPercentage,
    required List<_iiaq8h8d.WeeklyDayPoint> days,
    required List<_img2wpr8.HabitPeriodSummary> habitSummaries,
  }) = _WeeklyProgressSummaryImpl;

  factory WeeklyProgressSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return WeeklyProgressSummary(
      weekStartDate: jsonSerialization['weekStartDate'] as String,
      weekEndDate: jsonSerialization['weekEndDate'] as String,
      totalScheduled: jsonSerialization['totalScheduled'] as int,
      totalCompleted: jsonSerialization['totalCompleted'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
      days: _i6c3nkst.Protocol().deserialize<List<_iiaq8h8d.WeeklyDayPoint>>(
        jsonSerialization['days'],
      ),
      habitSummaries: _i6c3nkst.Protocol()
          .deserialize<List<_img2wpr8.HabitPeriodSummary>>(
            jsonSerialization['habitSummaries'],
          ),
    );
  }

  String weekStartDate;

  String weekEndDate;

  int totalScheduled;

  int totalCompleted;

  double completionPercentage;

  List<_iiaq8h8d.WeeklyDayPoint> days;

  List<_img2wpr8.HabitPeriodSummary> habitSummaries;

  /// Returns a shallow copy of this [WeeklyProgressSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WeeklyProgressSummary copyWith({
    String? weekStartDate,
    String? weekEndDate,
    int? totalScheduled,
    int? totalCompleted,
    double? completionPercentage,
    List<_iiaq8h8d.WeeklyDayPoint>? days,
    List<_img2wpr8.HabitPeriodSummary>? habitSummaries,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WeeklyProgressSummary',
      'weekStartDate': weekStartDate,
      'weekEndDate': weekEndDate,
      'totalScheduled': totalScheduled,
      'totalCompleted': totalCompleted,
      'completionPercentage': completionPercentage,
      'days': days.toJson(valueToJson: (v) => v.toJson()),
      'habitSummaries': habitSummaries.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WeeklyProgressSummary',
      'weekStartDate': weekStartDate,
      'weekEndDate': weekEndDate,
      'totalScheduled': totalScheduled,
      'totalCompleted': totalCompleted,
      'completionPercentage': completionPercentage,
      'days': days.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'habitSummaries': habitSummaries.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WeeklyProgressSummaryImpl extends WeeklyProgressSummary {
  _WeeklyProgressSummaryImpl({
    required String weekStartDate,
    required String weekEndDate,
    required int totalScheduled,
    required int totalCompleted,
    required double completionPercentage,
    required List<_iiaq8h8d.WeeklyDayPoint> days,
    required List<_img2wpr8.HabitPeriodSummary> habitSummaries,
  }) : super._(
         weekStartDate: weekStartDate,
         weekEndDate: weekEndDate,
         totalScheduled: totalScheduled,
         totalCompleted: totalCompleted,
         completionPercentage: completionPercentage,
         days: days,
         habitSummaries: habitSummaries,
       );

  /// Returns a shallow copy of this [WeeklyProgressSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WeeklyProgressSummary copyWith({
    String? weekStartDate,
    String? weekEndDate,
    int? totalScheduled,
    int? totalCompleted,
    double? completionPercentage,
    List<_iiaq8h8d.WeeklyDayPoint>? days,
    List<_img2wpr8.HabitPeriodSummary>? habitSummaries,
  }) {
    return WeeklyProgressSummary(
      weekStartDate: weekStartDate ?? this.weekStartDate,
      weekEndDate: weekEndDate ?? this.weekEndDate,
      totalScheduled: totalScheduled ?? this.totalScheduled,
      totalCompleted: totalCompleted ?? this.totalCompleted,
      completionPercentage: completionPercentage ?? this.completionPercentage,
      days: days ?? this.days.map((e0) => e0.copyWith()).toList(),
      habitSummaries:
          habitSummaries ??
          this.habitSummaries.map((e0) => e0.copyWith()).toList(),
    );
  }
}
