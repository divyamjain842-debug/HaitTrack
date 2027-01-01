// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../client.dart';
import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/habit_card.dart';
import '../widgets/note_dialog.dart';
import '../widgets/progress_charts.dart';
import '../widgets/state_views.dart';
import 'habit_details_screen.dart';

/// 9. Daily Progress Screen: Track today's or any date's pending/completed habits & notes.
class DailyProgressScreen extends StatefulWidget {
  final HabitAppController controller;
  final bool embedded;

  const DailyProgressScreen({
    super.key,
    required this.controller,
    this.embedded = false,
  });

  @override
  State<DailyProgressScreen> createState() => _DailyProgressScreenState();
}

class _DailyProgressScreenState extends State<DailyProgressScreen> {
  DateTime _selectedDate = DateTime.now();
  String _filter = 'all'; // all, pending, completed
  DailyProgressSummary? _summary;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerUpdated);
    _load();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerUpdated);
    super.dispose();
  }

  void _onControllerUpdated() {
    if (mounted) _load(silent: true);
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }
    try {
      final res = await client.completion.getDailyProgress(
        date: DateUtilsHelper.formatDate(_selectedDate),
        todayDate: DateUtilsHelper.todayDateStr(),
      );
      if (!mounted) return;
      setState(() {
        _summary = res;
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

  Future<void> _toggle(HabitWithProgress item) async {
    final dateStr = DateUtilsHelper.formatDate(_selectedDate);
    final isDone = item.todayCompletion?.isCompleted == true;
    try {
      if (isDone) {
        await widget.controller.undoCompletion(
          habitId: item.habit.id!,
          date: dateStr,
        );
      } else {
        await widget.controller.markCompleted(
          habitId: item.habit.id!,
          date: dateStr,
        );
      }
      await _load(silent: true);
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

  Future<void> _editNote(HabitWithProgress item) async {
    final dateStr = DateUtilsHelper.formatDate(_selectedDate);
    final note = await showDailyNoteDialog(
      context,
      habitName: item.habit.name,
      date: dateStr,
      initialNote: item.todayCompletion?.note,
    );
    if (note == null || !mounted) return;
    try {
      await widget.controller.saveNote(
        habitId: item.habit.id!,
        date: dateStr,
        note: note,
      );
      await _load(silent: true);
      if (mounted) showAppSnackBar(context, 'Note saved.');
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
    final body = _buildContent();
    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Progress')),
      body: body,
    );
  }

  Widget _buildContent() {
    if (_isLoading && _summary == null) {
      return const LoadingStateView();
    }
    if (_error != null && _summary == null) {
      return ErrorStateView(message: _error!, onRetry: _load);
    }
    final summary = _summary;
    if (summary == null) return const LoadingStateView();

    final items = summary.items.where((i) {
      final done = i.todayCompletion?.isCompleted == true;
      if (_filter == 'pending') return !done;
      if (_filter == 'completed') return done;
      return true;
    }).toList();

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 40),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _selectedDate =
                            _selectedDate.subtract(const Duration(days: 1));
                      });
                      _load();
                    },
                    icon: const Icon(Icons.chevron_left_rounded),
                  ),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      );
                      if (picked != null) {
                        setState(() => _selectedDate = picked);
                        _load();
                      }
                    },
                    child: Text(
                      DateUtilsHelper.friendlyDate(summary.date),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _selectedDate =
                            _selectedDate.add(const Duration(days: 1));
                      });
                      _load();
                    },
                    icon: const Icon(Icons.chevron_right_rounded),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  DailyProgressRing(
                    percentage: summary.completionPercentage,
                    size: 74,
                    strokeWidth: 8,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${summary.completedCount} / ${summary.totalScheduled} Completed',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Pending: ${summary.pendingCount} · Missed: ${summary.missedCount}',
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'all', label: Text('All')),
              ButtonSegment(value: 'pending', label: Text('Pending')),
              ButtonSegment(value: 'completed', label: Text('Completed')),
            ],
            selected: {_filter},
            onSelectionChanged: (sel) => setState(() => _filter = sel.first),
          ),
          const SizedBox(height: 12),
          if (items.isEmpty)
            const Card(
              child: EmptyStateView(
                icon: Icons.task_alt_rounded,
                title: 'No habits in this view',
                subtitle: 'Switch filters or select another date to view history.',
              ),
            )
          else
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: HabitCard(
                  item: item,
                  onToggleComplete: () => _toggle(item),
                  onEditNote: () => _editNote(item),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => HabitDetailsScreen(
                          controller: widget.controller,
                          habitId: item.habit.id!,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
