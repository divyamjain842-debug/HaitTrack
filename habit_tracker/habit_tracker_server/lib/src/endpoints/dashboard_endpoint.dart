import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/habit_analytics_helper.dart';
import '../services/habit_schedule_service.dart';
import '../services/habit_validation.dart';

/// Authenticated endpoint aggregating live dashboard KPIs and analytics reports.
class DashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns aggregated home dashboard metrics computed from live PostgreSQL records.
  Future<DashboardSummary> getDashboardSummary(
    Session session, {
    String? todayDate,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final refDate = HabitAnalyticsHelper.resolveReferenceDate(todayDate);
    final dataset = await HabitAnalyticsHelper.loadUserDataset(
      session,
      authUserId,
    );
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    final daily = HabitAnalyticsHelper.buildDailySummary(
      dataset: dataset,
      targetDate: refDate,
      todayDate: refDate,
    );
    final weekly = HabitAnalyticsHelper.buildWeeklySummary(
      dataset: dataset,
      referenceDate: refDate,
      todayDate: refDate,
    );

    var bestCurrentStreak = 0;
    var bestOverallStreak = 0;
    var totalActiveHabits = 0;

    for (final habit in dataset.habits) {
      if (habit.isActive) totalActiveHabits++;
      final completions = dataset.completionsByHabit[habit.id!] ?? const [];
      final stats = HabitScheduleService.computeStatistics(
        habit,
        completions,
        refDate,
      );
      if (stats.currentStreak > bestCurrentStreak) {
        bestCurrentStreak = stats.currentStreak;
      }
      if (stats.longestStreak > bestOverallStreak) {
        bestOverallStreak = stats.longestStreak;
      }
    }

    final habitMap = <int, Habit>{
      for (final h in dataset.habits)
        if (h.id != null) h.id!: h,
    };

    final recentActivity = <ActivityItem>[];
    for (final c in dataset.allCompletions) {
      if (!c.isCompleted && (c.note == null || c.note!.isEmpty)) continue;
      final habit = habitMap[c.habitId];
      if (habit == null) continue;
      recentActivity.add(
        ActivityItem(
          habitId: habit.id!,
          habitName: habit.name,
          habitColorHex: habit.colorHex,
          completedDate: c.completedDate,
          completedCount: c.completedCount,
          targetCount: habit.targetCount,
          note: c.note,
          updatedAt: c.updatedAt,
        ),
      );
      if (recentActivity.length >= 10) break;
    }

    return DashboardSummary(
      date: HabitScheduleService.formatDate(refDate),
      userName: profile?.fullName ?? 'Habit Tracker',
      totalActiveHabits: totalActiveHabits,
      todayScheduledCount: daily.totalScheduled,
      todayCompletedCount: daily.completedCount,
      todayPendingCount: daily.pendingCount,
      dailyCompletionPercentage: daily.completionPercentage,
      bestCurrentStreak: bestCurrentStreak,
      bestOverallStreak: bestOverallStreak,
      weeklyCompletionPercentage: weekly.completionPercentage,
      weeklyPoints: weekly.days,
      todayHabits: daily.items,
      recentActivity: recentActivity,
    );
  }

  /// Returns comprehensive statistics, category performance, and habit rankings.
  Future<StatisticsReport> getStatisticsReport(
    Session session, {
    String? todayDate,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final refDate = HabitAnalyticsHelper.resolveReferenceDate(todayDate);
    final dataset = await HabitAnalyticsHelper.loadUserDataset(
      session,
      authUserId,
    );
    final weekly = HabitAnalyticsHelper.buildWeeklySummary(
      dataset: dataset,
      referenceDate: refDate,
      todayDate: refDate,
    );

    var activeHabits = 0;
    var bestCurrentStreak = 0;
    var bestLongestStreak = 0;
    String? bestHabitName;
    var totalScheduledAll = 0;
    var totalCompletedAll = 0;

    final categoryHabitCount = <String, int>{};
    final categoryScheduled = <String, int>{};
    final categoryCompleted = <String, int>{};
    final rankings = <HabitPeriodSummary>[];

    for (final habit in dataset.habits) {
      if (habit.isActive) activeHabits++;
      final completions = dataset.completionsByHabit[habit.id!] ?? const [];
      final stats = HabitScheduleService.computeStatistics(
        habit,
        completions,
        refDate,
      );

      if (stats.currentStreak > bestCurrentStreak) {
        bestCurrentStreak = stats.currentStreak;
      }
      if (stats.longestStreak > bestLongestStreak) {
        bestLongestStreak = stats.longestStreak;
        bestHabitName = habit.name;
      } else if (bestHabitName == null && habit.isActive) {
        bestHabitName = habit.name;
      }

      totalScheduledAll += stats.totalScheduledDays;
      totalCompletedAll += stats.totalCompletedDays;

      categoryHabitCount[habit.category] =
          (categoryHabitCount[habit.category] ?? 0) + 1;
      categoryScheduled[habit.category] =
          (categoryScheduled[habit.category] ?? 0) + stats.totalScheduledDays;
      categoryCompleted[habit.category] =
          (categoryCompleted[habit.category] ?? 0) + stats.totalCompletedDays;

      rankings.add(
        HabitPeriodSummary(
          habit: habit,
          scheduledCount: stats.totalScheduledDays,
          completedCount: stats.totalCompletedDays,
          targetCount: habit.targetCount,
          completionPercentage: stats.completionPercentage,
          currentStreak: stats.currentStreak,
        ),
      );
    }

    rankings.sort(
      (a, b) => b.completionPercentage.compareTo(a.completionPercentage),
    );

    final categoryStats = <CategoryStat>[];
    for (final category in HabitValidation.defaultCategories) {
      final count = categoryHabitCount[category] ?? 0;
      if (count == 0) continue;
      final sched = categoryScheduled[category] ?? 0;
      final comp = categoryCompleted[category] ?? 0;
      final pct = sched == 0 ? 0.0 : min(100.0, (comp / sched) * 100.0);
      categoryStats.add(
        CategoryStat(
          category: category,
          habitCount: count,
          completedCount: comp,
          scheduledCount: sched,
          completionPercentage: double.parse(pct.toStringAsFixed(1)),
        ),
      );
    }

    final totalCompletionsAllTime =
        dataset.allCompletions.where((c) => c.isCompleted).length;
    final overallRate = totalScheduledAll == 0
        ? 0.0
        : min(100.0, (totalCompletedAll / totalScheduledAll) * 100.0);

    return StatisticsReport(
      totalHabits: dataset.habits.length,
      activeHabits: activeHabits,
      totalCompletionsAllTime: totalCompletionsAllTime,
      overallCompletionRate: double.parse(overallRate.toStringAsFixed(1)),
      bestCurrentStreak: bestCurrentStreak,
      bestLongestStreak: bestLongestStreak,
      bestHabitName: bestHabitName,
      categoryStats: categoryStats,
      weeklyTrend: weekly.days,
      habitRankings: rankings,
    );
  }
}
