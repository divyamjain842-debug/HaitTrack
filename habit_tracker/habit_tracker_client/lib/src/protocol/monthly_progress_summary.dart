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
import 'calendar_day_summary.dart' as _i3cgjfud;
import 'habit_period_summary.dart' as _img2wpr8;

/// Monthly progress summary including daily calendar cells and habit breakdown.
abstract class MonthlyProgressSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MonthlyProgressSummary._({
    required this.year,
    required this.month,
    required this.totalScheduled,
    required this.totalCompleted,
    required this.completionPercentage,
    required this.days,
    required this.habitSummaries,
  });

  factory MonthlyProgressSummary({
    required int year,
    required int month,
    required int totalScheduled,
    required int totalCompleted,
    required double completionPercentage,
    required List<_i3cgjfud.CalendarDaySummary> days,
    required List<_img2wpr8.HabitPeriodSummary> habitSummaries,
  }) = _MonthlyProgressSummaryImpl;

  factory MonthlyProgressSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return MonthlyProgressSummary(
      year: jsonSerialization['year'] as int,
      month: jsonSerialization['month'] as int,
      totalScheduled: jsonSerialization['totalScheduled'] as int,
      totalCompleted: jsonSerialization['totalCompleted'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
      days: _i6c3nkst.Protocol()
          .deserialize<List<_i3cgjfud.CalendarDaySummary>>(
            jsonSerialization['days'],
          ),
      habitSummaries: _i6c3nkst.Protocol()
          .deserialize<List<_img2wpr8.HabitPeriodSummary>>(
            jsonSerialization['habitSummaries'],
          ),
    );
  }

  int year;

  int month;

  int totalScheduled;

  int totalCompleted;

  double completionPercentage;

  List<_i3cgjfud.CalendarDaySummary> days;

  List<_img2wpr8.HabitPeriodSummary> habitSummaries;

  /// Returns a shallow copy of this [MonthlyProgressSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MonthlyProgressSummary copyWith({
    int? year,
    int? month,
    int? totalScheduled,
    int? totalCompleted,
    double? completionPercentage,
    List<_i3cgjfud.CalendarDaySummary>? days,
    List<_img2wpr8.HabitPeriodSummary>? habitSummaries,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MonthlyProgressSummary',
      'year': year,
      'month': month,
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
      '__className__': 'MonthlyProgressSummary',
      'year': year,
      'month': month,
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

class _MonthlyProgressSummaryImpl extends MonthlyProgressSummary {
  _MonthlyProgressSummaryImpl({
    required int year,
    required int month,
    required int totalScheduled,
    required int totalCompleted,
    required double completionPercentage,
    required List<_i3cgjfud.CalendarDaySummary> days,
    required List<_img2wpr8.HabitPeriodSummary> habitSummaries,
  }) : super._(
         year: year,
         month: month,
         totalScheduled: totalScheduled,
         totalCompleted: totalCompleted,
         completionPercentage: completionPercentage,
         days: days,
         habitSummaries: habitSummaries,
       );

  /// Returns a shallow copy of this [MonthlyProgressSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MonthlyProgressSummary copyWith({
    int? year,
    int? month,
    int? totalScheduled,
    int? totalCompleted,
    double? completionPercentage,
    List<_i3cgjfud.CalendarDaySummary>? days,
    List<_img2wpr8.HabitPeriodSummary>? habitSummaries,
  }) {
    return MonthlyProgressSummary(
      year: year ?? this.year,
      month: month ?? this.month,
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
