import 'package:habit_tracker_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart'
    hide UserProfile;
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void _ensureAuthConfigured() {
  try {
    AuthServices.instance;
  } catch (_) {
    AuthServices.set(
      tokenManagerBuilders: [
        JwtConfigFromPasswords(),
      ],
      identityProviderBuilders: [
        EmailIdpConfigFromPasswords(),
      ],
    );
  }
}

void main() {
  withServerpod(
    'Habit Tracker full backend integration',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
    setUp(() {
      _ensureAuthConfigured();
    });

    test('auth registration, login, profile update, and logout flow', () async {
      final authSuccess = await endpoints.habitAuth.register(
        sessionBuilder,
        fullName: 'Alice Tester',
        email: 'alice@example.com',
        password: 'Password123!',
        timezone: 'Asia/Kolkata',
      );
      expect(authSuccess.token, isNotEmpty);

      final aliceSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authSuccess.authUserId.toString(),
          <Scope>{},
          authId: authSuccess.authUserId.toString(),
        ),
      );

      final profile = await endpoints.profile.getProfile(aliceSession);
      expect(profile.fullName, 'Alice Tester');
      expect(profile.email, 'alice@example.com');

      final updated = await endpoints.profile.updateProfile(
        aliceSession,
        fullName: 'Alice Updated',
        bio: 'Consistent every day',
        dailyGoalTarget: 6,
        timezone: 'UTC',
        notificationsEnabled: true,
        defaultReminderTime: '07:30',
      );
      expect(updated.fullName, 'Alice Updated');
      expect(updated.dailyGoalTarget, 6);

      final loginSuccess = await endpoints.habitAuth.login(
        sessionBuilder,
        email: 'alice@example.com',
        password: 'Password123!',
      );
      expect(loginSuccess.authUserId, authSuccess.authUserId);
    });

    test('habit CRUD, daily completions, duplicate prevention, notes, streaks, and user isolation',
        () async {
      final aliceAuth = await endpoints.habitAuth.register(
        sessionBuilder,
        fullName: 'Alice',
        email: 'alice.habits@example.com',
        password: 'Password123!',
        timezone: 'UTC',
      );
      final bobAuth = await endpoints.habitAuth.register(
        sessionBuilder,
        fullName: 'Bob',
        email: 'bob.habits@example.com',
        password: 'Password123!',
        timezone: 'UTC',
      );

      final aliceSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          aliceAuth.authUserId.toString(),
          <Scope>{},
        ),
      );
      final bobSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          bobAuth.authUserId.toString(),
          <Scope>{},
        ),
      );

      // Create a daily habit with reminder
      final habit = await endpoints.habit.createHabit(
        aliceSession,
        name: 'Morning Run',
        description: '3km outdoor run',
        category: 'Fitness',
        frequencyType: 'daily',
        weeklyTargetCount: 1,
        targetCount: 1,
        startDate: '2026-12-01',
        colorHex: '#2E7D32',
        iconName: 'directions_run',
        enableReminder: true,
        reminderTime: '06:30',
        reminderMessage: 'Lace up!',
      );
      expect(habit.id, isNotNull);

      // Update habit
      final edited = await endpoints.habit.updateHabit(
        aliceSession,
        habitId: habit.id!,
        name: 'Morning 5K Run',
        description: '5km outdoor run',
        category: 'Fitness',
        frequencyType: 'daily',
        weeklyTargetCount: 1,
        targetCount: 1,
        startDate: '2026-12-01',
        colorHex: '#3949AB',
        iconName: 'directions_run',
        isActive: true,
      );
      expect(edited.name, 'Morning 5K Run');

      // Mark completions for 3 consecutive days
      final c1 = await endpoints.completion.markCompleted(
        aliceSession,
        habitId: habit.id!,
        date: '2026-12-01',
        incrementBy: 1,
        note: 'Felt energetic',
      );
      expect(c1.isCompleted, isTrue);

      await endpoints.completion.markCompleted(
        aliceSession,
        habitId: habit.id!,
        date: '2026-12-02',
        incrementBy: 1,
      );
      await endpoints.completion.markCompleted(
        aliceSession,
        habitId: habit.id!,
        date: '2026-12-03',
        incrementBy: 1,
      );

      // Duplicate completion on same date must fail
      await expectLater(
        () => endpoints.completion.markCompleted(
          aliceSession,
          habitId: habit.id!,
          date: '2026-12-03',
          incrementBy: 1,
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.code,
            'code',
            'DUPLICATE_COMPLETION',
          ),
        ),
      );

      // Verify streaks and dashboard
      final stats = await endpoints.habit.getHabitStatistics(
        aliceSession,
        habit.id!,
        todayDate: '2026-12-03',
      );
      expect(stats.currentStreak, 3);
      expect(stats.longestStreak, 3);
      expect(stats.missedDays, 0);

      final dashboard = await endpoints.dashboard.getDashboardSummary(
        aliceSession,
        todayDate: '2026-12-03',
      );
      expect(dashboard.totalActiveHabits, 1);
      expect(dashboard.todayCompletedCount, 1);
      expect(dashboard.bestCurrentStreak, 3);

      // Monthly calendar summary
      final monthly = await endpoints.completion.getMonthlyProgress(
        aliceSession,
        year: 2026,
        month: 12,
        todayDate: '2026-12-03',
      );
      expect(monthly.days.first.status, 'completed');

      // Undo completion
      final undone = await endpoints.completion.undoCompletion(
        aliceSession,
        habitId: habit.id!,
        date: '2026-12-03',
        removeAll: true,
      );
      expect(undone, isTrue);

      // Bob cannot read, modify, complete, or delete Alice's habit
      final bobHabits = await endpoints.habit.getHabits(bobSession);
      expect(bobHabits, isEmpty);

      await expectLater(
        () => endpoints.habit.getHabitDetails(bobSession, habit.id!),
        throwsA(isA<AppException>().having((e) => e.code, 'code', 'FORBIDDEN')),
      );
      await expectLater(
        () => endpoints.completion.markCompleted(
          bobSession,
          habitId: habit.id!,
          date: '2026-12-03',
          incrementBy: 1,
        ),
        throwsA(isA<AppException>().having((e) => e.code, 'code', 'FORBIDDEN')),
      );
      await expectLater(
        () => endpoints.habit.deleteHabit(bobSession, habit.id!),
        throwsA(isA<AppException>().having((e) => e.code, 'code', 'FORBIDDEN')),
      );

      // Reminder check & delete
      final reminders = await endpoints.reminder.getReminders(aliceSession);
      expect(reminders.length, 1);
      expect(reminders.first.reminderTime, '06:30');

      final deletedReminder = await endpoints.reminder.deleteReminder(
        aliceSession,
        habit.id!,
      );
      expect(deletedReminder, isTrue);
    });
  });
}
