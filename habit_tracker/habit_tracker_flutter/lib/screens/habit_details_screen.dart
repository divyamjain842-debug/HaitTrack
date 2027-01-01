// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../client.dart';
import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/note_dialog.dart';
import '../widgets/progress_charts.dart';
import '../widgets/state_views.dart';
import 'edit_habit_screen.dart';

/// 8. Habit Details Screen: Displays streaks, completion %, schedule, notes, and reminder config.
class HabitDetailsScreen extends StatefulWidget {
  final HabitAppController controller;
  final int habitId;

  const HabitDetailsScreen({
    super.key,
    required this.controller,
    required this.habitId,
  });

  @override
  State<HabitDetailsScreen> createState() => _HabitDetailsScreenState();
}

class _HabitDetailsScreenState extends State<HabitDetailsScreen> {
  HabitWithProgress? _details;
  HabitStatistics? _stats;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final today = DateUtilsHelper.todayDateStr();
      final results = await Future.wait([
        client.habit.getHabitDetails(widget.habitId, todayDate: today),
        client.habit.getHabitStatistics(widget.habitId, todayDate: today),
      ]);
      if (!mounted) return;
      setState(() {
        _details = results[0] as HabitWithProgress;
        _stats = results[1] as HabitStatistics;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = DateUtilsHelper.errorMessage(e);
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleTodayCompletion() async {
    final details = _details;
    if (details == null) return;
    final today = DateUtilsHelper.todayDateStr();
    final isDone = details.todayCompletion?.isCompleted == true;
    try {
      if (isDone) {
        await widget.controller.undoCompletion(
          habitId: widget.habitId,
          date: today,
        );
      } else {
        await widget.controller.markCompleted(
          habitId: widget.habitId,
          date: today,
        );
      }
      await _loadDetails();
    } catch (e) {
      if (mounted) {
        showAppSnackBar(
          context,
          DateUtilsHelper.errorMessage(e),
          isError: true,
        );
      }
    }
  }

  Future<void> _editReminder() async {
    final details = _details;
    if (details == null) return;
    final existing = details.reminder;
    var enabled = existing?.isEnabled ?? true;
    final parts = (existing?.reminderTime ?? '08:00').split(':');
    var pickedTime = TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 8,
      minute: int.tryParse(parts[1]) ?? 0,
    );
    final msgCtrl = TextEditingController(text: existing?.message ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text('Configure Reminder'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enable Reminder'),
                value: enabled,
                onChanged: (v) => setDialogState(() => enabled = v),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Reminder Time'),
                subtitle: Text(
                  '${pickedTime.hour.toString().padLeft(2, '0')}:${pickedTime.minute.toString().padLeft(2, '0')}',
                ),
                trailing: TextButton(
                  onPressed: () async {
                    final t = await showTimePicker(
                      context: ctx,
                      initialTime: pickedTime,
                    );
                    if (t != null) setDialogState(() => pickedTime = t);
                  },
                  child: const Text('Change'),
                ),
              ),
              TextField(
                controller: msgCtrl,
                decoration: const InputDecoration(
                  labelText: 'Custom message (optional)',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (saved != true || !mounted) return;
    try {
      final timeStr =
          '${pickedTime.hour.toString().padLeft(2, '0')}:${pickedTime.minute.toString().padLeft(2, '0')}';
      await widget.controller.upsertReminder(
        habitId: widget.habitId,
        reminderTime: timeStr,
        isEnabled: enabled,
        daysOfWeek: details.habit.selectedWeekdays,
        message: msgCtrl.text.trim(),
      );
      await _loadDetails();
      if (mounted) showAppSnackBar(context, 'Reminder updated.');
    } catch (e) {
      if (mounted) {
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
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Habit Details')),
        body: const LoadingStateView(),
      );
    }
    if (_error != null || _details == null || _stats == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Habit Details')),
        body: ErrorStateView(
          message: _error ?? 'Could not load habit details.',
          onRetry: _loadDetails,
        ),
      );
    }

    final details = _details!;
    final stats = _stats!;
    final habit = details.habit;
    final color = AppTheme.parseHex(habit.colorHex);
    final isDone = details.todayCompletion?.isCompleted == true;
    final streakUnit =
        (habit.frequencyType == 'weekly' || habit.frequencyType == 'custom_weekly')
            ? 'weeks'
            : 'days';

    return Scaffold(
      appBar: AppBar(
        title: Text(habit.name),
        actions: [
          IconButton(
            tooltip: 'Edit Habit',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () async {
              final changed = await Navigator.of(context).push<bool>(
                MaterialPageRoute<bool>(
                  builder: (_) => EditHabitScreen(
                    controller: widget.controller,
                    item: details,
                    onDeleted: () {
                      if (mounted) Navigator.of(context).pop();
                    },
                  ),
                ),
              );
              if (changed == true && mounted) {
                await _loadDetails();
              }
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadDetails,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        AppTheme.iconFor(habit.iconName),
                        color: color,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            habit.name,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${habit.category} · ${DateUtilsHelper.formatFrequency(habit)}',
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                          if (habit.description != null &&
                              habit.description!.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              habit.description!,
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ],
                      ),
                    ),
                    DailyProgressRing(
                      percentage: stats.completionPercentage,
                      size: 68,
                      strokeWidth: 7,
                      color: color,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDone ? AppTheme.textSecondary : color,
                    ),
                    onPressed: _toggleTodayCompletion,
                    icon: Icon(
                      isDone ? Icons.undo_rounded : Icons.check_circle_rounded,
                    ),
                    label: Text(
                      isDone ? 'Undo Today' : 'Mark Completed Today',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () async {
                    final today = DateUtilsHelper.todayDateStr();
                    final note = await showDailyNoteDialog(
                      context,
                      habitName: habit.name,
                      date: today,
                      initialNote: details.todayCompletion?.note,
                    );
                    if (note == null || !mounted) return;
                    await widget.controller.saveNote(
                      habitId: habit.id!,
                      date: today,
                      note: note,
                    );
                    await _loadDetails();
                  },
                  icon: const Icon(Icons.sticky_note_2_outlined),
                  label: const Text('Note'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.0,
              children: [
                _StatTile(
                  label: 'Current Streak',
                  value: '${stats.currentStreak} $streakUnit',
                  icon: Icons.local_fire_department_rounded,
                  color: AppTheme.warningAmber,
                ),
                _StatTile(
                  label: 'Longest Streak',
                  value: '${stats.longestStreak} $streakUnit',
                  icon: Icons.emoji_events_rounded,
                  color: AppTheme.primaryGreen,
                ),
                _StatTile(
                  label: 'Total Completed',
                  value: '${stats.totalCompletedDays} days',
                  icon: Icons.check_circle_outline_rounded,
                  color: AppTheme.accentIndigo,
                ),
                _StatTile(
                  label: 'Missed',
                  value: '${stats.missedDays}',
                  icon: Icons.event_busy_rounded,
                  color: AppTheme.errorRed,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Card(
              child: ListTile(
                leading: Icon(
                  details.reminder?.isEnabled == true
                      ? Icons.notifications_active_rounded
                      : Icons.notifications_off_outlined,
                  color: AppTheme.accentIndigo,
                ),
                title: const Text(
                  'Reminder Settings',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  details.reminder == null
                      ? 'No reminder configured'
                      : '${details.reminder!.isEnabled ? "Enabled" : "Paused"} at ${details.reminder!.reminderTime}',
                ),
                trailing: TextButton(
                  onPressed: _editReminder,
                  child: const Text('Configure'),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Completion History',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            if (stats.recentCompletions.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(18),
                  child: Text(
                    'No completions logged for this habit yet.',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                ),
              )
            else
              Card(
                child: Column(
                  children: stats.recentCompletions.map((c) {
                    return ListTile(
                      leading: Icon(
                        c.isCompleted
                            ? Icons.check_circle_rounded
                            : Icons.timelapse_rounded,
                        color: c.isCompleted ? color : AppTheme.warningAmber,
                      ),
                      title: Text(
                        DateUtilsHelper.friendlyDate(c.completedDate),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: c.note != null && c.note!.isNotEmpty
                          ? Text(c.note!)
                          : Text(
                              'Progress: ${c.completedCount}/${habit.targetCount}',
                            ),
                    );
                  }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    label,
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
