// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../services/reminder_notification_service.dart';
import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/habit_card.dart';
import '../widgets/note_dialog.dart';
import '../widgets/progress_charts.dart';
import '../widgets/state_views.dart';
import 'create_habit_screen.dart';
import 'daily_progress_screen.dart';
import 'habit_details_screen.dart';

/// 4. Home Dashboard: Live overview of today's progress, streaks, weekly chart, and activity.
class DashboardScreen extends StatelessWidget {
  final HabitAppController controller;
  final ValueChanged<int> onNavigateTab;

  const DashboardScreen({
    super.key,
    required this.controller,
    required this.onNavigateTab,
  });

  Future<void> _toggleHabit(
    BuildContext context,
    HabitWithProgress item,
  ) async {
    final today = DateUtilsHelper.todayDateStr();
    final isDone = item.todayCompletion?.isCompleted == true;
    try {
      if (isDone) {
        await controller.undoCompletion(
          habitId: item.habit.id!,
          date: today,
        );
      } else {
        await controller.markCompleted(
          habitId: item.habit.id!,
          date: today,
        );
      }
    } catch (e) {
      if (context.mounted) {
        showAppSnackBar(
          context,
          DateUtilsHelper.errorMessage(e),
          isError: true,
        );
      }
    }
  }

  Future<void> _editNote(
    BuildContext context,
    HabitWithProgress item,
  ) async {
    final today = DateUtilsHelper.todayDateStr();
    final note = await showDailyNoteDialog(
      context,
      habitName: item.habit.name,
      date: today,
      initialNote: item.todayCompletion?.note,
    );
    if (note == null || !context.mounted) return;
    try {
      await controller.saveNote(
        habitId: item.habit.id!,
        date: today,
        note: note,
      );
      if (context.mounted) showAppSnackBar(context, 'Daily note saved.');
    } catch (e) {
      if (context.mounted) {
        showAppSnackBar(
          context,
          DateUtilsHelper.errorMessage(e),
          isError: true,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final summary = controller.dashboard;
        if (controller.isLoading && summary == null) {
          return const Scaffold(body: LoadingStateView());
        }
        if (controller.errorMessage != null && summary == null) {
          return Scaffold(
            body: ErrorStateView(
              message: controller.errorMessage!,
              onRetry: controller.refreshAll,
            ),
          );
        }

        final data = summary;
        if (data == null) {
          return const Scaffold(body: LoadingStateView());
        }

        final dueReminders =
            ReminderNotificationService.instance.findInAppDueReminders(
          globalEnabled: controller.profile?.notificationsEnabled ?? true,
          habits: controller.habits,
        );

        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, ${data.userName}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  DateUtilsHelper.friendlyDate(data.date),
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Daily Progress View',
                icon: const Icon(Icons.today_rounded),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          DailyProgressScreen(controller: controller),
                    ),
                  );
                },
              ),
              IconButton(
                tooltip: 'Refresh',
                icon: const Icon(Icons.refresh_rounded),
                onPressed: controller.refreshAll,
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: AppTheme.primaryGreen,
            foregroundColor: Colors.white,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CreateHabitScreen(controller: controller),
                ),
              );
            },
            icon: const Icon(Icons.add_rounded),
            label: const Text('New Habit'),
          ),
          body: RefreshIndicator(
            onRefresh: controller.refreshAll,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              children: [
                if (dueReminders.isNotEmpty) ...[
                  _ReminderBanner(
                    reminders: dueReminders,
                    onTapItem: (item) => _toggleHabit(context, item),
                  ),
                  const SizedBox(height: 14),
                ],
                _HeroDailyCard(
                  summary: data,
                  onOpenDaily: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            DailyProgressScreen(controller: controller),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),
                _KpiGrid(summary: data),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Weekly Performance',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${data.weeklyCompletionPercentage.toStringAsFixed(0)}% avg',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.accentIndigo,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        WeeklyBarChart(points: data.weeklyPoints),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Today's Habits",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextButton(
                      onPressed: () => onNavigateTab(1),
                      child: const Text('Manage All'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (data.todayHabits.isEmpty)
                  Card(
                    child: EmptyStateView(
                      icon: Icons.spa_outlined,
                      title: 'No habits scheduled for today',
                      subtitle:
                          'Create your first habit to start building daily momentum.',
                      actionLabel: 'Create Habit',
                      onAction: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                CreateHabitScreen(controller: controller),
                          ),
                        );
                      },
                    ),
                  )
                else
                  ...data.todayHabits.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: HabitCard(
                        item: item,
                        onToggleComplete: () => _toggleHabit(context, item),
                        onEditNote: () => _editNote(context, item),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => HabitDetailsScreen(
                                controller: controller,
                                habitId: item.habit.id!,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                const Text(
                  'Recent Activity',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                if (data.recentActivity.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        'Complete a habit to see your recent activity timeline.',
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                    ),
                  )
                else
                  Card(
                    child: Column(
                      children: data.recentActivity.take(6).map((act) {
                        final color = AppTheme.parseHex(act.habitColorHex);
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: color.withValues(alpha: 0.12),
                            child: Icon(
                              Icons.check_rounded,
                              color: color,
                              size: 18,
                            ),
                          ),
                          title: Text(
                            act.habitName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            act.note != null && act.note!.isNotEmpty
                                ? '${act.completedDate} · "${act.note}"'
                                : '${act.completedDate} · ${act.completedCount}/${act.targetCount} completed',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HeroDailyCard extends StatelessWidget {
  final DashboardSummary summary;
  final VoidCallback onOpenDaily;

  const _HeroDailyCard({
    required this.summary,
    required this.onOpenDaily,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.primaryGreen,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onOpenDaily,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Today's Progress",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${summary.todayCompletedCount} of ${summary.todayScheduledCount} completed',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      summary.todayPendingCount == 0 &&
                              summary.todayScheduledCount > 0
                          ? 'All scheduled habits completed today!'
                          : '${summary.todayPendingCount} pending remaining today',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(56),
                ),
                child: DailyProgressRing(
                  percentage: summary.dailyCompletionPercentage,
                  size: 76,
                  strokeWidth: 8,
                  color: AppTheme.primaryGreen,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KpiGrid extends StatelessWidget {
  final DashboardSummary summary;
  const _KpiGrid({required this.summary});

  @override
  Widget build(BuildContext context) {
    final cards = [
      _KpiItem(
        label: 'Active Habits',
        value: '${summary.totalActiveHabits}',
        icon: Icons.layers_outlined,
        color: AppTheme.accentIndigo,
      ),
      _KpiItem(
        label: 'Pending Today',
        value: '${summary.todayPendingCount}',
        icon: Icons.hourglass_bottom_rounded,
        color: AppTheme.warningAmber,
      ),
      _KpiItem(
        label: 'Current Streak',
        value: '${summary.bestCurrentStreak}',
        icon: Icons.local_fire_department_rounded,
        color: const Color(0xFFD84315),
      ),
      _KpiItem(
        label: 'Best Streak',
        value: '${summary.bestOverallStreak}',
        icon: Icons.emoji_events_outlined,
        color: AppTheme.primaryGreen,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cards.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.05,
      ),
      itemBuilder: (_, index) => cards[index],
    );
  }
}

class _KpiItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _KpiItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReminderBanner extends StatelessWidget {
  final List<HabitWithProgress> reminders;
  final ValueChanged<HabitWithProgress> onTapItem;

  const _ReminderBanner({
    required this.reminders,
    required this.onTapItem,
  });

  @override
  Widget build(BuildContext context) {
    final first = reminders.first;
    return Card(
      color: AppTheme.accentIndigo.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppTheme.accentIndigo.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.notifications_active_rounded,
          color: AppTheme.accentIndigo,
        ),
        title: Text(
          'Reminder: ${first.habit.name} (${first.reminder?.reminderTime ?? ''})',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
        subtitle: Text(
          reminders.length > 1
              ? '+${reminders.length - 1} more reminder(s) due'
              : (first.reminder?.message ?? 'Tap Done to log completion'),
          style: const TextStyle(fontSize: 12),
        ),
        trailing: TextButton(
          onPressed: () => onTapItem(first),
          child: const Text('Done'),
        ),
      ),
    );
  }
}
