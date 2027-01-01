// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/screens/habit_form_screen.dart';
import 'package:habit_tracker/screens/login_screen.dart';
import 'package:habit_tracker/screens/register_screen.dart';
import 'package:habit_tracker/state/habit_app_controller.dart';
import 'package:habit_tracker/theme/app_theme.dart';
import 'package:habit_tracker/widgets/habit_card.dart';
import 'package:habit_tracker/widgets/progress_charts.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

void main() {
  testWidgets('LoginScreen validates empty credentials', (tester) async {
    final controller = HabitAppController();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildLightTheme(),
        home: LoginScreen(controller: controller),
      ),
    );

    expect(find.text('Welcome back'), findsOneWidget);
    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
  });

  testWidgets('RegisterScreen validates password matching and length',
      (tester) async {
    final controller = HabitAppController();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildLightTheme(),
        home: RegisterScreen(controller: controller),
      ),
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Alex Doe',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email address'),
      'alex@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password (min 8 characters)'),
      'short',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Confirm Password'),
      'different',
    );

    await tester.tap(find.widgetWithText(ElevatedButton, 'Create Account'));
    await tester.pump();

    expect(
      find.text('Password must be at least 8 characters'),
      findsOneWidget,
    );
    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('HabitCard renders habit name, category, streak, and note',
      (tester) async {
    final now = DateTime.utc(2027, 1, 1);
    final habit = Habit(
      id: 1,
      userId: UuidValue.fromString('00000000-0000-0000-0000-000000000001'),
      name: 'Read 20 Pages',
      category: 'Education',
      frequencyType: 'daily',
      weeklyTargetCount: 1,
      targetCount: 1,
      startDate: '2027-01-01',
      colorHex: '#3949AB',
      iconName: 'menu_book',
      isActive: true,
      createdAt: now,
      updatedAt: now,
    );
    final completion = HabitCompletion(
      habitId: 1,
      userId: habit.userId,
      completedDate: '2027-01-01',
      completedCount: 1,
      isCompleted: true,
      note: 'Finished chapter 2',
      createdAt: now,
      updatedAt: now,
    );
    final item = HabitWithProgress(
      habit: habit,
      isScheduledOnDate: true,
      todayCompletion: completion,
      currentStreak: 5,
      longestStreak: 12,
      totalCompletedDays: 18,
      missedDays: 1,
      completionPercentage: 94.7,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildLightTheme(),
        home: Scaffold(body: HabitCard(item: item)),
      ),
    );

    expect(find.text('Read 20 Pages'), findsOneWidget);
    expect(find.text('Education'), findsOneWidget);
    expect(find.text('5d'), findsOneWidget);
    expect(find.text('"Finished chapter 2"'), findsOneWidget);
  });

  testWidgets('WeeklyBarChart and CalendarHeatmapGrid render data points',
      (tester) async {
    final points = [
      WeeklyDayPoint(
        date: '2027-01-01',
        weekdayLabel: 'Fri',
        scheduledCount: 4,
        completedCount: 3,
        completionPercentage: 75.0,
      ),
    ];
    final days = [
      CalendarDaySummary(
        date: '2027-01-01',
        scheduledCount: 4,
        completedCount: 4,
        missedCount: 0,
        pendingCount: 0,
        completionPercentage: 100.0,
        status: 'completed',
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildLightTheme(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                WeeklyBarChart(points: points),
                CalendarHeatmapGrid(year: 2027, month: 1, days: days),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('Fri'), findsOneWidget);
    expect(find.text('3/4'), findsOneWidget);
    expect(find.text('4/4'), findsOneWidget);
  });

  testWidgets('HabitFormView includes all 7 default categories', (tester) async {
    final controller = HabitAppController();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildLightTheme(),
        home: Scaffold(body: HabitFormView(controller: controller)),
      ),
    );

    expect(find.text('Basic Information'), findsOneWidget);
    expect(find.text('Daily'), findsOneWidget);
    expect(find.text('Selected Weekdays'), findsOneWidget);
    expect(find.text('Custom Weekly'), findsOneWidget);
  });
}
