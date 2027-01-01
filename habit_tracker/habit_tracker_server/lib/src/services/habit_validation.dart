import '../generated/protocol.dart';

/// Validation helpers and constants for habits, schedules, and reminders.
abstract final class HabitValidation {
  /// Default habit categories available across backend and frontend.
  static const List<String> defaultCategories = [
    'Health',
    'Fitness',
    'Education',
    'Productivity',
    'Personal Development',
    'Lifestyle',
    'Other',
  ];

  /// Supported habit frequency types.
  static const List<String> frequencyTypes = [
    'daily',
    'weekly',
    'weekdays',
    'custom_weekly',
  ];

  static final RegExp _datePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');
  static final RegExp _timePattern = RegExp(r'^([01]\d|2[0-3]):[0-5]\d$');
  static final RegExp _hexPattern = RegExp(r'^#[0-9A-Fa-f]{6}$');

  /// Validates a habit creation/update payload and throws [AppException] on error.
  static void validateHabitInput({
    required String name,
    required String category,
    required String frequencyType,
    List<int>? selectedWeekdays,
    required int weeklyTargetCount,
    required int targetCount,
    required String startDate,
    required String colorHex,
  }) {
    if (name.trim().isEmpty) {
      throw AppException(
        message: 'Habit name is required.',
        code: 'VALIDATION_ERROR',
      );
    }
    if (name.trim().length > 100) {
      throw AppException(
        message: 'Habit name must be 100 characters or fewer.',
        code: 'VALIDATION_ERROR',
      );
    }
    if (!defaultCategories.contains(category)) {
      throw AppException(
        message: 'Invalid category "$category".',
        code: 'VALIDATION_ERROR',
      );
    }
    if (!frequencyTypes.contains(frequencyType)) {
      throw AppException(
        message: 'Invalid frequency type "$frequencyType".',
        code: 'VALIDATION_ERROR',
      );
    }
    if (frequencyType == 'weekdays') {
      if (selectedWeekdays == null || selectedWeekdays.isEmpty) {
        throw AppException(
          message: 'Select at least one weekday for a weekday schedule.',
          code: 'VALIDATION_ERROR',
        );
      }
      final valid = selectedWeekdays.every((d) => d >= 1 && d <= 7);
      if (!valid) {
        throw AppException(
          message: 'Weekdays must be between 1 (Monday) and 7 (Sunday).',
          code: 'VALIDATION_ERROR',
        );
      }
    }
    if (weeklyTargetCount < 1 || weeklyTargetCount > 7) {
      throw AppException(
        message: 'Weekly target count must be between 1 and 7.',
        code: 'VALIDATION_ERROR',
      );
    }
    if (targetCount < 1 || targetCount > 100) {
      throw AppException(
        message: 'Daily target count must be between 1 and 100.',
        code: 'VALIDATION_ERROR',
      );
    }
    validateDateString(startDate, fieldName: 'Start date');
    if (!_hexPattern.hasMatch(colorHex)) {
      throw AppException(
        message: 'Color must be a 6-digit hex code such as #2E7D32.',
        code: 'VALIDATION_ERROR',
      );
    }
  }

  /// Validates and parses a YYYY-MM-DD calendar date string into UTC midnight.
  static DateTime validateDateString(
    String value, {
    String fieldName = 'Date',
  }) {
    if (!_datePattern.hasMatch(value)) {
      throw AppException(
        message: '$fieldName must be formatted as YYYY-MM-DD.',
        code: 'VALIDATION_ERROR',
      );
    }
    final parts = value.split('-').map(int.parse).toList();
    final year = parts[0];
    final month = parts[1];
    final day = parts[2];
    final parsed = DateTime.utc(year, month, day);
    if (parsed.year != year || parsed.month != month || parsed.day != day) {
      throw AppException(
        message: '$fieldName "$value" is not a valid calendar date.',
        code: 'VALIDATION_ERROR',
      );
    }
    return parsed;
  }

  /// Validates an HH:mm 24-hour reminder time string.
  static void validateTimeString(String value) {
    if (!_timePattern.hasMatch(value)) {
      throw AppException(
        message: 'Reminder time must be formatted as HH:mm (00:00–23:59).',
        code: 'VALIDATION_ERROR',
      );
    }
  }
}
