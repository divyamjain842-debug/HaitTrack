import 'package:habit_tracker_client/habit_tracker_client.dart';

/// Date formatting, frequency label, and error message utilities.
abstract final class DateUtilsHelper {
  static const List<String> monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> shortWeekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  /// Returns today's local date formatted as YYYY-MM-DD.
  static String todayDateStr() => formatDate(DateTime.now());

  /// Formats a [DateTime] into YYYY-MM-DD using its calendar year/month/day.
  static String formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Parses YYYY-MM-DD into a local [DateTime].
  static DateTime parseDate(String yyyyMmDd) {
    final parts = yyyyMmDd.split('-').map(int.parse).toList();
    return DateTime(parts[0], parts[1], parts[2]);
  }

  /// Formats YYYY-MM-DD as e.g. "Mon, Jan 1, 2027".
  static String friendlyDate(String yyyyMmDd) {
    final dt = parseDate(yyyyMmDd);
    final weekday = shortWeekdays[dt.weekday - 1];
    final month = monthNames[dt.month - 1].substring(0, 3);
    return '$weekday, $month ${dt.day}, ${dt.year}';
  }

  /// Formats habit frequency for display in cards and detail views.
  static String formatFrequency(Habit habit) {
    switch (habit.frequencyType) {
      case 'daily':
        return 'Daily';
      case 'weekly':
        return 'Weekly (1x/week)';
      case 'custom_weekly':
        return '${habit.weeklyTargetCount}x per week';
      case 'weekdays':
        final days = (habit.selectedWeekdays ?? [])
            .where((d) => d >= 1 && d <= 7)
            .map((d) => shortWeekdays[d - 1])
            .join(', ');
        return days.isEmpty ? 'Selected weekdays' : days;
      default:
        return habit.frequencyType;
    }
  }

  /// Extracts a clean user-facing error message from Serverpod or network errors.
  static String errorMessage(Object error) {
    if (error is AppException) return error.message;
    final raw = error.toString();
    if (raw.startsWith('Exception: ')) {
      return raw.substring('Exception: '.length);
    }
    return raw;
  }
}
