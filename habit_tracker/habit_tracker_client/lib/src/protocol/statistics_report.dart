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
import 'category_stat.dart' as _iqcq50w2;
import 'habit_period_summary.dart' as _img2wpr8;
import 'weekly_day_point.dart' as _iiaq8h8d;

/// Comprehensive statistics and analytics report across all user habits.
abstract class StatisticsReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StatisticsReport._({
    required this.totalHabits,
    required this.activeHabits,
    required this.totalCompletionsAllTime,
    required this.overallCompletionRate,
    required this.bestCurrentStreak,
    required this.bestLongestStreak,
    this.bestHabitName,
    required this.categoryStats,
    required this.weeklyTrend,
    required this.habitRankings,
  });

  factory StatisticsReport({
    required int totalHabits,
    required int activeHabits,
    required int totalCompletionsAllTime,
    required double overallCompletionRate,
    required int bestCurrentStreak,
    required int bestLongestStreak,
    String? bestHabitName,
    required List<_iqcq50w2.CategoryStat> categoryStats,
    required List<_iiaq8h8d.WeeklyDayPoint> weeklyTrend,
    required List<_img2wpr8.HabitPeriodSummary> habitRankings,
  }) = _StatisticsReportImpl;

  factory StatisticsReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return StatisticsReport(
      totalHabits: jsonSerialization['totalHabits'] as int,
      activeHabits: jsonSerialization['activeHabits'] as int,
      totalCompletionsAllTime:
          jsonSerialization['totalCompletionsAllTime'] as int,
      overallCompletionRate: (jsonSerialization['overallCompletionRate'] as num)
          .toDouble(),
      bestCurrentStreak: jsonSerialization['bestCurrentStreak'] as int,
      bestLongestStreak: jsonSerialization['bestLongestStreak'] as int,
      bestHabitName: jsonSerialization['bestHabitName'] as String?,
      categoryStats: _i6c3nkst.Protocol()
          .deserialize<List<_iqcq50w2.CategoryStat>>(
            jsonSerialization['categoryStats'],
          ),
      weeklyTrend: _i6c3nkst.Protocol()
          .deserialize<List<_iiaq8h8d.WeeklyDayPoint>>(
            jsonSerialization['weeklyTrend'],
          ),
      habitRankings: _i6c3nkst.Protocol()
          .deserialize<List<_img2wpr8.HabitPeriodSummary>>(
            jsonSerialization['habitRankings'],
          ),
    );
  }

  int totalHabits;

  int activeHabits;

  int totalCompletionsAllTime;

  double overallCompletionRate;

  int bestCurrentStreak;

  int bestLongestStreak;

  String? bestHabitName;

  List<_iqcq50w2.CategoryStat> categoryStats;

  List<_iiaq8h8d.WeeklyDayPoint> weeklyTrend;

  List<_img2wpr8.HabitPeriodSummary> habitRankings;

  /// Returns a shallow copy of this [StatisticsReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StatisticsReport copyWith({
    int? totalHabits,
    int? activeHabits,
    int? totalCompletionsAllTime,
    double? overallCompletionRate,
    int? bestCurrentStreak,
    int? bestLongestStreak,
    String? bestHabitName,
    List<_iqcq50w2.CategoryStat>? categoryStats,
    List<_iiaq8h8d.WeeklyDayPoint>? weeklyTrend,
    List<_img2wpr8.HabitPeriodSummary>? habitRankings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StatisticsReport',
      'totalHabits': totalHabits,
      'activeHabits': activeHabits,
      'totalCompletionsAllTime': totalCompletionsAllTime,
      'overallCompletionRate': overallCompletionRate,
      'bestCurrentStreak': bestCurrentStreak,
      'bestLongestStreak': bestLongestStreak,
      if (bestHabitName != null) 'bestHabitName': bestHabitName,
      'categoryStats': categoryStats.toJson(valueToJson: (v) => v.toJson()),
      'weeklyTrend': weeklyTrend.toJson(valueToJson: (v) => v.toJson()),
      'habitRankings': habitRankings.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StatisticsReport',
      'totalHabits': totalHabits,
      'activeHabits': activeHabits,
      'totalCompletionsAllTime': totalCompletionsAllTime,
      'overallCompletionRate': overallCompletionRate,
      'bestCurrentStreak': bestCurrentStreak,
      'bestLongestStreak': bestLongestStreak,
      if (bestHabitName != null) 'bestHabitName': bestHabitName,
      'categoryStats': categoryStats.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'weeklyTrend': weeklyTrend.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'habitRankings': habitRankings.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StatisticsReportImpl extends StatisticsReport {
  _StatisticsReportImpl({
    required int totalHabits,
    required int activeHabits,
    required int totalCompletionsAllTime,
    required double overallCompletionRate,
    required int bestCurrentStreak,
    required int bestLongestStreak,
    String? bestHabitName,
    required List<_iqcq50w2.CategoryStat> categoryStats,
    required List<_iiaq8h8d.WeeklyDayPoint> weeklyTrend,
    required List<_img2wpr8.HabitPeriodSummary> habitRankings,
  }) : super._(
         totalHabits: totalHabits,
         activeHabits: activeHabits,
         totalCompletionsAllTime: totalCompletionsAllTime,
         overallCompletionRate: overallCompletionRate,
         bestCurrentStreak: bestCurrentStreak,
         bestLongestStreak: bestLongestStreak,
         bestHabitName: bestHabitName,
         categoryStats: categoryStats,
         weeklyTrend: weeklyTrend,
         habitRankings: habitRankings,
       );

  /// Returns a shallow copy of this [StatisticsReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StatisticsReport copyWith({
    int? totalHabits,
    int? activeHabits,
    int? totalCompletionsAllTime,
    double? overallCompletionRate,
    int? bestCurrentStreak,
    int? bestLongestStreak,
    Object? bestHabitName = _Undefined,
    List<_iqcq50w2.CategoryStat>? categoryStats,
    List<_iiaq8h8d.WeeklyDayPoint>? weeklyTrend,
    List<_img2wpr8.HabitPeriodSummary>? habitRankings,
  }) {
    return StatisticsReport(
      totalHabits: totalHabits ?? this.totalHabits,
      activeHabits: activeHabits ?? this.activeHabits,
      totalCompletionsAllTime:
          totalCompletionsAllTime ?? this.totalCompletionsAllTime,
      overallCompletionRate:
          overallCompletionRate ?? this.overallCompletionRate,
      bestCurrentStreak: bestCurrentStreak ?? this.bestCurrentStreak,
      bestLongestStreak: bestLongestStreak ?? this.bestLongestStreak,
      bestHabitName: bestHabitName is String?
          ? bestHabitName
          : this.bestHabitName,
      categoryStats:
          categoryStats ??
          this.categoryStats.map((e0) => e0.copyWith()).toList(),
      weeklyTrend:
          weeklyTrend ?? this.weeklyTrend.map((e0) => e0.copyWith()).toList(),
      habitRankings:
          habitRankings ??
          this.habitRankings.map((e0) => e0.copyWith()).toList(),
    );
  }
}
