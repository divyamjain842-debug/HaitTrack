import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../theme/app_theme.dart';

/// Animated circular completion ring indicator.
class DailyProgressRing extends StatelessWidget {
  final double percentage;
  final double size;
  final double strokeWidth;
  final Color color;
  final String? centerLabel;

  const DailyProgressRing({
    super.key,
    required this.percentage,
    this.size = 88,
    this.strokeWidth = 9,
    this.color = AppTheme.primaryGreen,
    this.centerLabel,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = percentage.clamp(0.0, 100.0);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: clamped / 100.0),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(size, size),
                painter: _RingPainter(
                  progress: value,
                  strokeWidth: strokeWidth,
                  color: color,
                  trackColor: color.withValues(alpha: 0.14),
                ),
              ),
              Text(
                centerLabel ?? '${clamped.round()}%',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color color;
  final Color trackColor;

  _RingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.color,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

/// Clean 7-day vertical bar chart for weekly completion percentages.
class WeeklyBarChart extends StatelessWidget {
  final List<WeeklyDayPoint> points;
  final Color barColor;

  const WeeklyBarChart({
    super.key,
    required this.points,
    this.barColor = AppTheme.primaryGreen,
  });

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return const SizedBox(
        height: 150,
        child: Center(child: Text('No weekly data yet')),
      );
    }

    return SizedBox(
      height: 170,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: points.map((p) {
          final pct = p.completionPercentage.clamp(0.0, 100.0);
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${pct.round()}%',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: 24,
                        decoration: BoxDecoration(
                          color: AppTheme.borderSubtle.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: FractionallySizedBox(
                          heightFactor: math.max(0.04, pct / 100.0),
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            decoration: BoxDecoration(
                              color: pct >= 100
                                  ? AppTheme.primaryGreen
                                  : pct > 0
                                      ? AppTheme.accentIndigo
                                      : AppTheme.borderSubtle,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    p.weekdayLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  Text(
                    '${p.completedCount}/${p.scheduledCount}',
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Interactive monthly calendar & intensity heatmap grid.
class CalendarHeatmapGrid extends StatelessWidget {
  final int year;
  final int month;
  final List<CalendarDaySummary> days;
  final String? selectedDate;
  final ValueChanged<CalendarDaySummary>? onSelectDay;

  const CalendarHeatmapGrid({
    super.key,
    required this.year,
    required this.month,
    required this.days,
    this.selectedDate,
    this.onSelectDay,
  });

  @override
  Widget build(BuildContext context) {
    final firstWeekday = DateTime(year, month, 1).weekday; // 1=Mon..7=Sun
    final leadingBlanks = firstWeekday - 1;
    final totalCells = leadingBlanks + days.length;
    final rows = (totalCells / 7).ceil();

    return Column(
      children: [
        const Row(
          children: [
            _WeekdayHeader('M'),
            _WeekdayHeader('T'),
            _WeekdayHeader('W'),
            _WeekdayHeader('T'),
            _WeekdayHeader('F'),
            _WeekdayHeader('S'),
            _WeekdayHeader('S'),
          ],
        ),
        const SizedBox(height: 8),
        for (var r = 0; r < rows; r++)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                for (var c = 0; c < 7; c++)
                  Expanded(
                    child: _buildCell(context, r * 7 + c - leadingBlanks),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildCell(BuildContext context, int dayIndex) {
    if (dayIndex < 0 || dayIndex >= days.length) {
      return const SizedBox(height: 44);
    }
    final day = days[dayIndex];
    final dayNumber = int.parse(day.date.split('-').last);
    final isSelected = selectedDate == day.date;

    final Color bg;
    final Color fg;
    Border? border;

    switch (day.status) {
      case 'completed':
        bg = AppTheme.primaryGreen;
        fg = Colors.white;
      case 'partial':
        bg = AppTheme.warningAmber.withValues(alpha: 0.22);
        fg = const Color(0xFF8C5300);
      case 'missed':
        bg = AppTheme.errorRed.withValues(alpha: 0.14);
        fg = AppTheme.errorRed;
      case 'pending':
        bg = AppTheme.accentIndigo.withValues(alpha: 0.12);
        fg = AppTheme.accentIndigo;
      default:
        bg = AppTheme.surfaceBg;
        fg = AppTheme.textSecondary;
    }

    if (isSelected) {
      border = Border.all(color: AppTheme.textPrimary, width: 2);
    } else if (day.status == 'pending') {
      border = Border.all(
        color: AppTheme.accentIndigo.withValues(alpha: 0.35),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: InkWell(
        borderRadius: BorderRadius.circular(11),
        onTap: onSelectDay == null ? null : () => onSelectDay!(day),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(11),
            border: border,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$dayNumber',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
              if (day.scheduledCount > 0)
                Text(
                  '${day.completedCount}/${day.scheduledCount}',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: fg.withValues(alpha: 0.85),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeekdayHeader extends StatelessWidget {
  final String label;
  const _WeekdayHeader(this.label);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
