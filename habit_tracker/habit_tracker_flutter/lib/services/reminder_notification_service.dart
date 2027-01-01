import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Local notification and reminder synchronization service.
class ReminderNotificationService {
  ReminderNotificationService._();

  static final ReminderNotificationService instance =
      ReminderNotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// Initializes local notification plugin and timezone database safely.
  Future<void> initialize() async {
    if (_initialized) return;
    try {
      tz.initializeTimeZones();
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      const linuxSettings = LinuxInitializationSettings(
        defaultActionName: 'Open HabitTrack',
      );
      const windowsSettings = WindowsInitializationSettings(
        appName: 'HabitTrack',
        appUserModelId: 'com.habittracker.habit_tracker',
        guid: 'f2a8b7d4-3c6e-4b88-9e1a-7f8c2a5b1d01',
      );
      const settings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
        macOS: darwinSettings,
        linux: linuxSettings,
        windows: windowsSettings,
      );
      await _plugin.initialize(settings: settings);
      _initialized = true;
    } catch (e) {
      debugPrint('Notification initialization skipped/unsupported: $e');
    }
  }

  /// Requests OS notification permissions where applicable.
  Future<bool> requestPermissions() async {
    await initialize();
    try {
      if (kIsWeb) return true;
      if (defaultTargetPlatform == TargetPlatform.android) {
        final android = _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        return await android?.requestNotificationsPermission() ?? true;
      }
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final ios = _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
        return await ios?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            true;
      }
      return true;
    } catch (e) {
      debugPrint('Notification permission request failed: $e');
      return false;
    }
  }

  /// Syncs scheduled local notifications with backend [HabitReminder] rows.
  Future<void> syncHabitReminders({
    required bool globalEnabled,
    required List<HabitWithProgress> habits,
  }) async {
    await initialize();
    if (!_initialized || kIsWeb) return;
    try {
      await _plugin.cancelAll();
      if (!globalEnabled) return;

      for (final item in habits) {
        final reminder = item.reminder;
        final habitId = item.habit.id;
        if (!item.habit.isActive ||
            reminder == null ||
            !reminder.isEnabled ||
            habitId == null) {
          continue;
        }
        final parts = reminder.reminderTime.split(':');
        if (parts.length != 2) continue;
        final hour = int.tryParse(parts[0]) ?? 8;
        final minute = int.tryParse(parts[1]) ?? 0;

        final now = tz.TZDateTime.now(tz.local);
        var scheduled = tz.TZDateTime(
          tz.local,
          now.year,
          now.month,
          now.day,
          hour,
          minute,
        );
        if (scheduled.isBefore(now)) {
          scheduled = scheduled.add(const Duration(days: 1));
        }

        const details = NotificationDetails(
          android: AndroidNotificationDetails(
            'habit_reminders_channel',
            'Habit Reminders',
            channelDescription: 'Daily reminders for scheduled habits',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        );

        await _plugin.zonedSchedule(
          id: habitId,
          title: 'Habit Reminder: ${item.habit.name}',
          body: reminder.message ?? 'Time to complete "${item.habit.name}"!',
          scheduledDate: scheduled,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }
    } catch (e) {
      debugPrint('Failed to sync local notifications: $e');
    }
  }

  /// Returns habits that have an enabled reminder due within the current hour.
  List<HabitWithProgress> findInAppDueReminders({
    required bool globalEnabled,
    required List<HabitWithProgress> habits,
  }) {
    if (!globalEnabled) return const [];
    final now = DateTime.now();
    final nowMinutes = now.hour * 60 + now.minute;
    return habits.where((item) {
      final reminder = item.reminder;
      if (!item.habit.isActive || reminder == null || !reminder.isEnabled) {
        return false;
      }
      if (item.todayCompletion?.isCompleted == true) return false;
      final days = reminder.daysOfWeek ?? item.habit.selectedWeekdays;
      if (days != null && days.isNotEmpty && !days.contains(now.weekday)) {
        return false;
      }
      final parts = reminder.reminderTime.split(':');
      if (parts.length != 2) return false;
      final remMin =
          (int.tryParse(parts[0]) ?? 0) * 60 + (int.tryParse(parts[1]) ?? 0);
      return nowMinutes >= remMin && (nowMinutes - remMin) <= 180;
    }).toList();
  }
}
