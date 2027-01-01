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

/// 12. Habit Calendar Screen: Monthly status grid with selectable historical day details.
class HabitCalendarScreen extends StatefulWidget {
  final HabitAppController controller;

  const HabitCalendarScreen({super.key, required this.controller});

  @override
  State<HabitCalendarScreen> createState() => _HabitCalendarScreenState();
}

class _HabitCalendarScreenState extends State<HabitCalendarScreen> {
  late int _year;
  late int _month;
  late String _selectedDate;
  MonthlyProgressSummary? _monthly;
  DailyProgressSummary? _selectedDaySummary;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _year = now.year;
    _month = now.month;
    _selectedDate = DateUtilsHelper.todayDateStr();
    widget.controller.addListener(_onUpdated);
    _load();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onUpdated);
    super.dispose();
  }

  void _onUpdated() {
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
      final today = DateUtilsHelper.todayDateStr();
      final results = await Future.wait([
        client.completion.getMonthlyProgress(
          year: _year,
          month: _month,
          todayDate: today,
        ),
        client.completion.getDailyProgress(
          date: _selectedDate,
          todayDate: today,
        ),
      ]);
      if (!mounted) return;
      setState(() {
        _monthly = results[0] as MonthlyProgressSummary;
        _selectedDaySummary = results[1] as DailyProgressSummary;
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

  Future<void> _selectDate(String date) async {
    setState(() => _selectedDate = date);
    try {
      final daily = await client.completion.getDailyProgress(
        date: date,
        todayDate: DateUtilsHelper.todayDateStr(),
      );
      if (mounted) setState(() => _selectedDaySummary = daily);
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

  void _shiftMonth(int delta) {
    final dt = DateTime(_year, _month + delta, 1);
    setState(() {
      _year = dt.year;
      _month = dt.month;
      _selectedDate = DateUtilsHelper.formatDate(dt);
    });
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habit Calendar')),
      body: _isLoading && _monthly == null
          ? const LoadingStateView()
          : _error != null && _monthly == null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    onPressed: () => _shiftMonth(-1),
                                    icon: const Icon(Icons.chevron_left_rounded),
                                  ),
                                  Text(
                                    '${DateUtilsHelper.monthNames[_month - 1]} $_year',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => _shiftMonth(1),
                                    icon:
                                        const Icon(Icons.chevron_right_rounded),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (_monthly != null)
                                CalendarHeatmapGrid(
                                  year: _year,
                                  month: _month,
                                  days: _monthly!.days,
                                  selectedDate: _selectedDate,
                                  onSelectDay: (d) => _selectDate(d.date),
                                ),
                              const SizedBox(height: 10),
                              const Wrap(
                                spacing: 14,
                                runSpacing: 6,
                                alignment: WrapAlignment.center,
                                children: [
                                  _LegendDot(
                                    color: AppTheme.primaryGreen,
                                    label: 'Completed',
                                  ),
                                  _LegendDot(
                                    color: AppTheme.warningAmber,
                                    label: 'Partial',
                                  ),
                                  _LegendDot(
                                    color: AppTheme.errorRed,
                                    label: 'Missed',
                                  ),
                                  _LegendDot(
                                    color: AppTheme.accentIndigo,
                                    label: 'Pending',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'History for ${DateUtilsHelper.friendlyDate(_selectedDate)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (_selectedDaySummary == null)
                        const LoadingStateView(message: 'Loading day history...')
                      else if (_selectedDaySummary!.items.isEmpty)
                        const Card(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Text(
                              'No habits scheduled on this date.',
                              style: TextStyle(color: AppTheme.textSecondary),
                            ),
                          ),
                        )
                      else
                        ..._selectedDaySummary!.items.map((item) {
                          final isDone =
                              item.todayCompletion?.isCompleted == true;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: HabitCard(
                              item: item,
                              onToggleComplete: () async {
                                try {
                                  if (isDone) {
                                    await widget.controller.undoCompletion(
                                      habitId: item.habit.id!,
                                      date: _selectedDate,
                                    );
                                  } else {
                                    await widget.controller.markCompleted(
                                      habitId: item.habit.id!,
                                      date: _selectedDate,
                                    );
                                  }
                                  await _load(silent: true);
                                } catch (e) {
                                  if (context.mounted) {
                                    showAppSnackBar(
                                      context,
                                      DateUtilsHelper.errorMessage(e),
                                      isError: true,
                                    );
                                  }
                                }
                              },
                              onEditNote: () async {
                                final note = await showDailyNoteDialog(
                                  context,
                                  habitName: item.habit.name,
                                  date: _selectedDate,
                                  initialNote: item.todayCompletion?.note,
                                );
                                if (note == null || !context.mounted) return;
                                await widget.controller.saveNote(
                                  habitId: item.habit.id!,
                                  date: _selectedDate,
                                  note: note,
                                );
                                await _load(silent: true);
                              },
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
                          );
                        }),
                    ],
                  ),
                ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
        ),
      ],
    );
  }
}
