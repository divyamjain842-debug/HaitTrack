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
import 'activity_item.dart' as _irh51hj1;
import 'habit_with_progress.dart' as _ihlk801k;
import 'weekly_day_point.dart' as _iiaq8h8d;

/// Aggregated dashboard payload computed from live PostgreSQL records.
abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.date,
    required this.userName,
    required this.totalActiveHabits,
    required this.todayScheduledCount,
    required this.todayCompletedCount,
    required this.todayPendingCount,
    required this.dailyCompletionPercentage,
    required this.bestCurrentStreak,
    required this.bestOverallStreak,
    required this.weeklyCompletionPercentage,
    required this.weeklyPoints,
    required this.todayHabits,
    required this.recentActivity,
  });

  factory DashboardSummary({
    required String date,
    required String userName,
    required int totalActiveHabits,
    required int todayScheduledCount,
    required int todayCompletedCount,
    required int todayPendingCount,
    required double dailyCompletionPercentage,
    required int bestCurrentStreak,
    required int bestOverallStreak,
    required double weeklyCompletionPercentage,
    required List<_iiaq8h8d.WeeklyDayPoint> weeklyPoints,
    required List<_ihlk801k.HabitWithProgress> todayHabits,
    required List<_irh51hj1.ActivityItem> recentActivity,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      date: jsonSerialization['date'] as String,
      userName: jsonSerialization['userName'] as String,
      totalActiveHabits: jsonSerialization['totalActiveHabits'] as int,
      todayScheduledCount: jsonSerialization['todayScheduledCount'] as int,
      todayCompletedCount: jsonSerialization['todayCompletedCount'] as int,
      todayPendingCount: jsonSerialization['todayPendingCount'] as int,
      dailyCompletionPercentage:
          (jsonSerialization['dailyCompletionPercentage'] as num).toDouble(),
      bestCurrentStreak: jsonSerialization['bestCurrentStreak'] as int,
      bestOverallStreak: jsonSerialization['bestOverallStreak'] as int,
      weeklyCompletionPercentage:
          (jsonSerialization['weeklyCompletionPercentage'] as num).toDouble(),
      weeklyPoints: _i6c3nkst.Protocol()
          .deserialize<List<_iiaq8h8d.WeeklyDayPoint>>(
            jsonSerialization['weeklyPoints'],
          ),
      todayHabits: _i6c3nkst.Protocol()
          .deserialize<List<_ihlk801k.HabitWithProgress>>(
            jsonSerialization['todayHabits'],
          ),
      recentActivity: _i6c3nkst.Protocol()
          .deserialize<List<_irh51hj1.ActivityItem>>(
            jsonSerialization['recentActivity'],
          ),
    );
  }

  String date;

  String userName;

  int totalActiveHabits;

  int todayScheduledCount;

  int todayCompletedCount;

  int todayPendingCount;

  double dailyCompletionPercentage;

  int bestCurrentStreak;

  int bestOverallStreak;

  double weeklyCompletionPercentage;

  List<_iiaq8h8d.WeeklyDayPoint> weeklyPoints;

  List<_ihlk801k.HabitWithProgress> todayHabits;

  List<_irh51hj1.ActivityItem> recentActivity;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    String? date,
    String? userName,
    int? totalActiveHabits,
    int? todayScheduledCount,
    int? todayCompletedCount,
    int? todayPendingCount,
    double? dailyCompletionPercentage,
    int? bestCurrentStreak,
    int? bestOverallStreak,
    double? weeklyCompletionPercentage,
    List<_iiaq8h8d.WeeklyDayPoint>? weeklyPoints,
    List<_ihlk801k.HabitWithProgress>? todayHabits,
    List<_irh51hj1.ActivityItem>? recentActivity,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'date': date,
      'userName': userName,
      'totalActiveHabits': totalActiveHabits,
      'todayScheduledCount': todayScheduledCount,
      'todayCompletedCount': todayCompletedCount,
      'todayPendingCount': todayPendingCount,
      'dailyCompletionPercentage': dailyCompletionPercentage,
      'bestCurrentStreak': bestCurrentStreak,
      'bestOverallStreak': bestOverallStreak,
      'weeklyCompletionPercentage': weeklyCompletionPercentage,
      'weeklyPoints': weeklyPoints.toJson(valueToJson: (v) => v.toJson()),
      'todayHabits': todayHabits.toJson(valueToJson: (v) => v.toJson()),
      'recentActivity': recentActivity.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'date': date,
      'userName': userName,
      'totalActiveHabits': totalActiveHabits,
      'todayScheduledCount': todayScheduledCount,
      'todayCompletedCount': todayCompletedCount,
      'todayPendingCount': todayPendingCount,
      'dailyCompletionPercentage': dailyCompletionPercentage,
      'bestCurrentStreak': bestCurrentStreak,
      'bestOverallStreak': bestOverallStreak,
      'weeklyCompletionPercentage': weeklyCompletionPercentage,
      'weeklyPoints': weeklyPoints.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'todayHabits': todayHabits.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentActivity': recentActivity.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required String date,
    required String userName,
    required int totalActiveHabits,
    required int todayScheduledCount,
    required int todayCompletedCount,
    required int todayPendingCount,
    required double dailyCompletionPercentage,
    required int bestCurrentStreak,
    required int bestOverallStreak,
    required double weeklyCompletionPercentage,
    required List<_iiaq8h8d.WeeklyDayPoint> weeklyPoints,
    required List<_ihlk801k.HabitWithProgress> todayHabits,
    required List<_irh51hj1.ActivityItem> recentActivity,
  }) : super._(
         date: date,
         userName: userName,
         totalActiveHabits: totalActiveHabits,
         todayScheduledCount: todayScheduledCount,
         todayCompletedCount: todayCompletedCount,
         todayPendingCount: todayPendingCount,
         dailyCompletionPercentage: dailyCompletionPercentage,
         bestCurrentStreak: bestCurrentStreak,
         bestOverallStreak: bestOverallStreak,
         weeklyCompletionPercentage: weeklyCompletionPercentage,
         weeklyPoints: weeklyPoints,
         todayHabits: todayHabits,
         recentActivity: recentActivity,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    String? date,
    String? userName,
    int? totalActiveHabits,
    int? todayScheduledCount,
    int? todayCompletedCount,
    int? todayPendingCount,
    double? dailyCompletionPercentage,
    int? bestCurrentStreak,
    int? bestOverallStreak,
    double? weeklyCompletionPercentage,
    List<_iiaq8h8d.WeeklyDayPoint>? weeklyPoints,
    List<_ihlk801k.HabitWithProgress>? todayHabits,
    List<_irh51hj1.ActivityItem>? recentActivity,
  }) {
    return DashboardSummary(
      date: date ?? this.date,
      userName: userName ?? this.userName,
      totalActiveHabits: totalActiveHabits ?? this.totalActiveHabits,
      todayScheduledCount: todayScheduledCount ?? this.todayScheduledCount,
      todayCompletedCount: todayCompletedCount ?? this.todayCompletedCount,
      todayPendingCount: todayPendingCount ?? this.todayPendingCount,
      dailyCompletionPercentage:
          dailyCompletionPercentage ?? this.dailyCompletionPercentage,
      bestCurrentStreak: bestCurrentStreak ?? this.bestCurrentStreak,
      bestOverallStreak: bestOverallStreak ?? this.bestOverallStreak,
      weeklyCompletionPercentage:
          weeklyCompletionPercentage ?? this.weeklyCompletionPercentage,
      weeklyPoints:
          weeklyPoints ?? this.weeklyPoints.map((e0) => e0.copyWith()).toList(),
      todayHabits:
          todayHabits ?? this.todayHabits.map((e0) => e0.copyWith()).toList(),
      recentActivity:
          recentActivity ??
          this.recentActivity.map((e0) => e0.copyWith()).toList(),
    );
  }
}
