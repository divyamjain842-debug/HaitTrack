import 'package:habit_tracker_server/src/generated/protocol.dart';
import 'package:habit_tracker_server/src/services/habit_schedule_service.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

Habit _makeHabit({
  required String frequencyType,
  List<int>? selectedWeekdays,
  int weeklyTargetCount = 1,
  String startDate = '2026-12-01',
}) {
  final now = DateTime.utc(2026, 12, 1);
  return Habit(
    id: 1,
    userId: UuidValue.fromString('00000000-0000-0000-0000-000000000001'),
    name: 'Test Habit',
    category: 'Health',
    frequencyType: frequencyType,
    selectedWeekdays: selectedWeekdays,
    weeklyTargetCount: weeklyTargetCount,
    targetCount: 1,
    startDate: startDate,
    colorHex: '#2E7D32',
    iconName: 'check_circle',
    isActive: true,
    createdAt: now,
    updatedAt: now,
  );
}

HabitCompletion _makeCompletion(String date) {
  final now = DateTime.utc(2026, 12, 1);
  return HabitCompletion(
    habitId: 1,
    userId: UuidValue.fromString('00000000-0000-0000-0000-000000000001'),
    completedDate: date,
    completedCount: 1,
    isCompleted: true,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  group('HabitScheduleService', () {
    test('daily habit calculates current streak, longest streak, and missed days', () {
      final habit = _makeHabit(
        frequencyType: 'daily',
        startDate: '2026-12-01',
      );
      final completions = [
        _makeCompletion('2026-12-01'),
        _makeCompletion('2026-12-02'),
        _makeCompletion('2026-12-03'),
        // Dec 4 missed!
        _makeCompletion('2026-12-05'),
        _makeCompletion('2026-12-06'),
        // Dec 7 (reference date) is still pending today
      ];

      final stats = HabitScheduleService.computeStatistics(
        habit,
        completions,
        DateTime.utc(2026, 12, 7),
      );

      expect(stats.currentStreak, 2);
      expect(stats.longestStreak, 3);
      expect(stats.totalCompletedDays, 5);
      expect(stats.missedDays, 1);
      expect(stats.totalScheduledDays, 7);
    });

    test('weekdays habit does not break streak on unscheduled days', () {
      // 2026-12-07 is Monday, Dec 9 is Wed, Dec 11 is Fri, Dec 14 is Mon
      final habit = _makeHabit(
        frequencyType: 'weekdays',
        selectedWeekdays: [DateTime.monday, DateTime.wednesday, DateTime.friday],
        startDate: '2026-12-07',
      );
      final completions = [
        _makeCompletion('2026-12-07'), // Mon
        _makeCompletion('2026-12-09'), // Wed
        _makeCompletion('2026-12-11'), // Fri
        _makeCompletion('2026-12-14'), // Mon
      ];

      final stats = HabitScheduleService.computeStatistics(
        habit,
        completions,
        DateTime.utc(2026, 12, 15), // Tue (unscheduled)
      );

      expect(stats.currentStreak, 4);
      expect(stats.longestStreak, 4);
      expect(stats.missedDays, 0);
      expect(stats.completionPercentage, 100.0);
    });

    test('weekly habit does not break streak on non-completed days within satisfied weeks', () {
      // Week 1: Mon 2026-12-07 .. Sun 2026-12-13
      // Week 2: Mon 2026-12-14 .. Sun 2026-12-20
      // Week 3: Mon 2026-12-21 .. Sun 2026-12-27 (reference date: Wed Dec 23)
      final habit = _makeHabit(
        frequencyType: 'weekly',
        weeklyTargetCount: 1,
        startDate: '2026-12-07',
      );
      final completions = [
        _makeCompletion('2026-12-08'), // Tue in Week 1
        _makeCompletion('2026-12-19'), // Sat in Week 2
      ];

      final stats = HabitScheduleService.computeStatistics(
        habit,
        completions,
        DateTime.utc(2026, 12, 23), // Wed in Week 3 (in progress)
      );

      expect(stats.currentStreak, 2);
      expect(stats.longestStreak, 2);
      expect(stats.missedDays, 0);
      expect(stats.totalCompletedDays, 2);
    });

    test('custom_weekly habit tracks multi-day weekly targets and breaks on missed past week', () {
      final habit = _makeHabit(
        frequencyType: 'custom_weekly',
        weeklyTargetCount: 3,
        startDate: '2026-12-07',
      );
      final completions = [
        // Week 1 (Dec 7-13): 3 completions -> met
        _makeCompletion('2026-12-07'),
        _makeCompletion('2026-12-09'),
        _makeCompletion('2026-12-12'),
        // Week 2 (Dec 14-20): only 2 completions -> missed by 1!
        _makeCompletion('2026-12-14'),
        _makeCompletion('2026-12-18'),
        // Week 3 (Dec 21-27): 3 completions -> met
        _makeCompletion('2026-12-21'),
        _makeCompletion('2026-12-22'),
        _makeCompletion('2026-12-23'),
      ];

      final stats = HabitScheduleService.computeStatistics(
        habit,
        completions,
        DateTime.utc(2026, 12, 24),
      );

      expect(stats.currentStreak, 1);
      expect(stats.longestStreak, 1);
      expect(stats.missedDays, 1);
      expect(stats.totalCompletedDays, 8);
    });
  });
}
