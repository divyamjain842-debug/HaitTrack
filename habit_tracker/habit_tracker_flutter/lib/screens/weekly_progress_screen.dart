// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../client.dart';
import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/progress_charts.dart';
import '../widgets/state_views.dart';

/// 10. Weekly Progress Screen: 7-day bar chart and per-habit weekly completion rates.
class WeeklyProgressScreen extends StatefulWidget {
  final HabitAppController controller;
  final bool embedded;

  const WeeklyProgressScreen({
    super.key,
    required this.controller,
    this.embedded = false,
  });

  @override
  State<WeeklyProgressScreen> createState() => _WeeklyProgressScreenState();
}

class _WeeklyProgressScreenState extends State<WeeklyProgressScreen> {
  DateTime _referenceDate = DateTime.now();
  WeeklyProgressSummary? _summary;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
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
      final res = await client.completion.getWeeklyProgress(
        referenceDate: DateUtilsHelper.formatDate(_referenceDate),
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

  @override
  Widget build(BuildContext context) {
    final content = _buildContent();
    if (widget.embedded) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Weekly Progress')),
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
                    onPressed: () {
                      setState(() {
                        _referenceDate =
                            _referenceDate.subtract(const Duration(days: 7));
                      });
                      _load();
                    },
                    icon: const Icon(Icons.chevron_left_rounded),
                  ),
                  Text(
                    '${summary.weekStartDate} → ${summary.weekEndDate}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _referenceDate =
                            _referenceDate.add(const Duration(days: 7));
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Weekly Completion',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${summary.totalCompleted}/${summary.totalScheduled} (${summary.completionPercentage.toStringAsFixed(1)}%)',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primaryGreen,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  WeeklyBarChart(points: summary.days),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Habit Breakdown',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          if (summary.habitSummaries.isEmpty)
            const Card(
              child: EmptyStateView(
                icon: Icons.bar_chart_rounded,
                title: 'No habits this week',
                subtitle: 'Create an active habit to track weekly consistency.',
              ),
            )
          else
            ...summary.habitSummaries.map((h) {
              final color = AppTheme.parseHex(h.habit.colorHex);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                h.habit.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Text(
                              '${h.completedCount}/${h.scheduledCount} (${h.completionPercentage.round()}%)',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: (h.completionPercentage / 100.0).clamp(0, 1),
                            minHeight: 8,
                            backgroundColor: color.withValues(alpha: 0.14),
                            valueColor: AlwaysStoppedAnimation(color),
                          ),
                        ),
                      ],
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
