// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';

/// Rounded habit card displaying category, schedule, streak, progress, and actions.
class HabitCard extends StatelessWidget {
  final HabitWithProgress item;
  final VoidCallback? onTap;
  final VoidCallback? onToggleComplete;
  final VoidCallback? onEditNote;

  const HabitCard({
    super.key,
    required this.item,
    this.onTap,
    this.onToggleComplete,
    this.onEditNote,
  });

  @override
  Widget build(BuildContext context) {
    final habit = item.habit;
    final color = AppTheme.parseHex(habit.colorHex);
    final completion = item.todayCompletion;
    final isDone = completion?.isCompleted == true;
    final currentCount = completion?.completedCount ?? 0;
    final targetCount = habit.targetCount;
    final streakUnit = (habit.frequencyType == 'weekly' ||
            habit.frequencyType == 'custom_weekly')
        ? 'wk'
        : 'd';

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  AppTheme.iconFor(habit.iconName),
                  color: color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            habit.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: habit.isActive
                                  ? AppTheme.textPrimary
                                  : AppTheme.textSecondary,
                              decoration:
                                  isDone ? TextDecoration.lineThrough : null,
                            ),
                          ),
                        ),
                        if (!habit.isActive)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.borderSubtle,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Paused',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _MiniPill(
                          label: habit.category,
                          color: color,
                        ),
                        Text(
                          DateUtilsHelper.formatFrequency(habit),
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.local_fire_department_rounded,
                              size: 14,
                              color: AppTheme.warningAmber,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '${item.currentStreak}$streakUnit',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    if (targetCount > 1) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: (currentCount / targetCount).clamp(0, 1),
                                minHeight: 6,
                                backgroundColor: color.withValues(alpha: 0.14),
                                valueColor: AlwaysStoppedAnimation(color),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$currentCount/$targetCount${habit.unitLabel != null ? ' ${habit.unitLabel}' : ''}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (completion?.note != null &&
                        completion!.note!.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        '"${completion.note}"',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (onEditNote != null)
                IconButton(
                  tooltip: 'Add/Edit Daily Note',
                  icon: Icon(
                    completion?.note != null && completion!.note!.isNotEmpty
                        ? Icons.sticky_note_2_rounded
                        : Icons.sticky_note_2_outlined,
                    size: 20,
                    color: completion?.note != null &&
                            completion!.note!.isNotEmpty
                        ? AppTheme.accentIndigo
                        : AppTheme.textSecondary,
                  ),
                  onPressed: onEditNote,
                ),
              if (onToggleComplete != null)
                InkWell(
                  onTap: onToggleComplete,
                  borderRadius: BorderRadius.circular(14),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isDone ? color : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDone ? color : AppTheme.borderSubtle,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      isDone
                          ? Icons.check_rounded
                          : (targetCount > 1 && currentCount > 0
                              ? Icons.add_rounded
                              : Icons.check_rounded),
                      size: 20,
                      color: isDone
                          ? Colors.white
                          : AppTheme.textSecondary.withValues(alpha: 0.45),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniPill extends StatelessWidget {
  final String label;
  final Color color;

  const _MiniPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
