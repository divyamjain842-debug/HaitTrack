// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../client.dart';
import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/progress_charts.dart';
import '../widgets/state_views.dart';

/// 13. Statistics and Reports Screen: Category breakdown, rankings, and streaks.
class StatisticsReportsScreen extends StatefulWidget {
  final HabitAppController controller;
  final bool embedded;

  const StatisticsReportsScreen({
    super.key,
    required this.controller,
    this.embedded = false,
  });

  @override
  State<StatisticsReportsScreen> createState() =>
      _StatisticsReportsScreenState();
}

class _StatisticsReportsScreenState extends State<StatisticsReportsScreen> {
  StatisticsReport? _report;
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
      final res = await client.dashboard.getStatisticsReport(
        todayDate: DateUtilsHelper.todayDateStr(),
      );
      if (!mounted) return;
      setState(() {
        _report = res;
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
      appBar: AppBar(title: const Text('Statistics & Reports')),
      body: content,
    );
  }

  Widget _buildContent() {
    if (_isLoading && _report == null) return const LoadingStateView();
    if (_error != null && _report == null) {
      return ErrorStateView(message: _error!, onRetry: _load);
    }
    final report = _report;
    if (report == null) return const LoadingStateView();

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 40),
        children: [
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.9,
            children: [
              _ReportStatCard(
                label: 'Overall Consistency',
                value: '${report.overallCompletionRate.toStringAsFixed(1)}%',
                color: AppTheme.primaryGreen,
              ),
              _ReportStatCard(
                label: 'Total Check-Ins',
                value: '${report.totalCompletionsAllTime}',
                color: AppTheme.accentIndigo,
              ),
              _ReportStatCard(
                label: 'Best Current Streak',
                value: '${report.bestCurrentStreak}',
                color: AppTheme.warningAmber,
              ),
              _ReportStatCard(
                label: 'All-Time Best Streak',
                value: '${report.bestLongestStreak}',
                color: const Color(0xFF00796B),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '7-Day Completion Trend',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 14),
                  WeeklyBarChart(points: report.weeklyTrend),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Performance by Category',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          if (report.categoryStats.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  'Create habits across categories to see category analytics.',
                  style: TextStyle(color: AppTheme.textSecondary),
                ),
              ),
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: report.categoryStats.map((cat) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${cat.category} (${cat.habitCount})',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${cat.completionPercentage.toStringAsFixed(1)}%',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.primaryGreen,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value:
                                  (cat.completionPercentage / 100.0).clamp(0, 1),
                              minHeight: 7,
                              backgroundColor:
                                  AppTheme.primaryGreen.withValues(alpha: 0.12),
                              valueColor: const AlwaysStoppedAnimation(
                                AppTheme.primaryGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          const SizedBox(height: 16),
          const Text(
            'Habit Leaderboard',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          if (report.habitRankings.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  'No habit rankings available yet.',
                  style: TextStyle(color: AppTheme.textSecondary),
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: report.habitRankings.asMap().entries.map((entry) {
                  final idx = entry.key + 1;
                  final item = entry.value;
                  final color = AppTheme.parseHex(item.habit.colorHex);
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: color.withValues(alpha: 0.12),
                      child: Text(
                        '#$idx',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: color,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    title: Text(
                      item.habit.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${item.completedCount} completed · Streak ${item.currentStreak}',
                    ),
                    trailing: Text(
                      '${item.completionPercentage.round()}%',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}

class _ReportStatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ReportStatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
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
    );
  }
}
