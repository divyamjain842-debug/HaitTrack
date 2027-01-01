// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../client.dart';
import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/progress_charts.dart';
import '../widgets/state_views.dart';

/// 11. Monthly Progress Screen: Monthly completion rate, heatmap, and per-habit breakdown.
class MonthlyProgressScreen extends StatefulWidget {
  final HabitAppController controller;
  final bool embedded;

  const MonthlyProgressScreen({
    super.key,
    required this.controller,
    this.embedded = false,
  });

  @override
  State<MonthlyProgressScreen> createState() => _MonthlyProgressScreenState();
}

class _MonthlyProgressScreenState extends State<MonthlyProgressScreen> {
  late int _year;
  late int _month;
  MonthlyProgressSummary? _summary;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _year = now.year;
    _month = now.month;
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
      final res = await client.completion.getMonthlyProgress(
        year: _year,
        month: _month,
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

  void _shiftMonth(int delta) {
    final dt = DateTime(_year, _month + delta, 1);
    setState(() {
      _year = dt.year;
      _month = dt.month;
    });
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final content = _buildContent();
    if (widget.embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Progress')),
      body: content,
    );
  }

  Widget _buildContent() {
    if (_isLoading && _summary == null) return const LoadingStateView();
    if (_error != null && _summary == null) {
      return ErrorStateView(message: _error!, onRetry: _load);
    }
    final summary = _summary;
    if (summary == null) return const LoadingStateView();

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
                    onPressed: () => _shiftMonth(-1),
                    icon: const Icon(Icons.chevron_left_rounded),
                  ),
                  Text(
                    '${DateUtilsHelper.monthNames[_month - 1]} $_year',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    onPressed: () => _shiftMonth(1),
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
                    color: AppTheme.accentIndigo,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${summary.totalCompleted} of ${summary.totalScheduled} completed',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Monthly consistency rate: ${summary.completionPercentage.toStringAsFixed(1)}%',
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
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Monthly Heatmap',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  CalendarHeatmapGrid(
                    year: _year,
                    month: _month,
                    days: summary.days,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Per-Habit Monthly Performance',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          if (summary.habitSummaries.isEmpty)
            const Card(
              child: EmptyStateView(
                icon: Icons.calendar_today_outlined,
                title: 'No habit data for this month',
                subtitle: 'Active habits scheduled in this month will appear here.',
              ),
            )
          else
            ...summary.habitSummaries.map((h) {
              final color = AppTheme.parseHex(h.habit.colorHex);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    title: Text(
                      h.habit.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: (h.completionPercentage / 100.0).clamp(0, 1),
                          minHeight: 7,
                          backgroundColor: color.withValues(alpha: 0.14),
                          valueColor: AlwaysStoppedAnimation(color),
                        ),
                      ),
                    ),
                    trailing: Text(
                      '${h.completionPercentage.round()}%',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
