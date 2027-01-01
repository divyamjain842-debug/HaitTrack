/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:habit_tracker_client/src/protocol/protocol.dart' as _i6c3nkst;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'habit.dart' as _ico243dm;
import 'habit_completion.dart' as _iaiimrw9;
import 'habit_reminder.dart' as _iilnbqx4;

/// Habit paired with completion status on a target date, streak metrics, and reminder.
abstract class HabitWithProgress
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HabitWithProgress._({
    required this.habit,
    required this.isScheduledOnDate,
    this.todayCompletion,
    required this.currentStreak,
    required this.longestStreak,
    required this.totalCompletedDays,
    required this.missedDays,
    required this.completionPercentage,
    this.reminder,
  });

  factory HabitWithProgress({
    required _ico243dm.Habit habit,
    required bool isScheduledOnDate,
    _iaiimrw9.HabitCompletion? todayCompletion,
    required int currentStreak,
    required int longestStreak,
    required int totalCompletedDays,
    required int missedDays,
    required double completionPercentage,
    _iilnbqx4.HabitReminder? reminder,
  }) = _HabitWithProgressImpl;

  factory HabitWithProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return HabitWithProgress(
      habit: _i6c3nkst.Protocol().deserialize<_ico243dm.Habit>(
        jsonSerialization['habit'],
      ),
      isScheduledOnDate: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isScheduledOnDate'],
      ),
      todayCompletion: jsonSerialization['todayCompletion'] == null
          ? null
          : _i6c3nkst.Protocol().deserialize<_iaiimrw9.HabitCompletion>(
              jsonSerialization['todayCompletion'],
            ),
      currentStreak: jsonSerialization['currentStreak'] as int,
      longestStreak: jsonSerialization['longestStreak'] as int,
      totalCompletedDays: jsonSerialization['totalCompletedDays'] as int,
      missedDays: jsonSerialization['missedDays'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
      reminder: jsonSerialization['reminder'] == null
          ? null
          : _i6c3nkst.Protocol().deserialize<_iilnbqx4.HabitReminder>(
              jsonSerialization['reminder'],
            ),
    );
  }

  _ico243dm.Habit habit;

  bool isScheduledOnDate;

  _iaiimrw9.HabitCompletion? todayCompletion;

  int currentStreak;

  int longestStreak;

  int totalCompletedDays;

  int missedDays;

  double completionPercentage;

  _iilnbqx4.HabitReminder? reminder;

  /// Returns a shallow copy of this [HabitWithProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HabitWithProgress copyWith({
    _ico243dm.Habit? habit,
    bool? isScheduledOnDate,
    _iaiimrw9.HabitCompletion? todayCompletion =
        const _UndefinedHabitWithProgress$todayCompletion(),
    int? currentStreak,
    int? longestStreak,
    int? totalCompletedDays,
    int? missedDays,
    double? completionPercentage,
    _iilnbqx4.HabitReminder? reminder =
        const _UndefinedHabitWithProgress$reminder(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HabitWithProgress',
      'habit': habit.toJson(),
      'isScheduledOnDate': isScheduledOnDate,
      if (todayCompletion != null) 'todayCompletion': todayCompletion?.toJson(),
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'totalCompletedDays': totalCompletedDays,
      'missedDays': missedDays,
      'completionPercentage': completionPercentage,
      if (reminder != null) 'reminder': reminder?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HabitWithProgress',
      'habit': habit.toJsonForProtocol(),
      'isScheduledOnDate': isScheduledOnDate,
      if (todayCompletion != null)
        'todayCompletion': todayCompletion?.toJsonForProtocol(),
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'totalCompletedDays': totalCompletedDays,
      'missedDays': missedDays,
      'completionPercentage': completionPercentage,
      if (reminder != null) 'reminder': reminder?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedHabitWithProgress$todayCompletion extends _isc.UndefinedSentinel
    implements _iaiimrw9.HabitCompletion {
  const _UndefinedHabitWithProgress$todayCompletion();
}

class _UndefinedHabitWithProgress$reminder extends _isc.UndefinedSentinel
    implements _iilnbqx4.HabitReminder {
  const _UndefinedHabitWithProgress$reminder();
}

class _HabitWithProgressImpl extends HabitWithProgress {
  _HabitWithProgressImpl({
    required _ico243dm.Habit habit,
    required bool isScheduledOnDate,
    _iaiimrw9.HabitCompletion? todayCompletion,
    required int currentStreak,
    required int longestStreak,
    required int totalCompletedDays,
    required int missedDays,
    required double completionPercentage,
    _iilnbqx4.HabitReminder? reminder,
  }) : super._(
         habit: habit,
         isScheduledOnDate: isScheduledOnDate,
         todayCompletion: todayCompletion,
         currentStreak: currentStreak,
         longestStreak: longestStreak,
         totalCompletedDays: totalCompletedDays,
         missedDays: missedDays,
         completionPercentage: completionPercentage,
         reminder: reminder,
       );

  /// Returns a shallow copy of this [HabitWithProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HabitWithProgress copyWith({
    _ico243dm.Habit? habit,
    bool? isScheduledOnDate,
    _iaiimrw9.HabitCompletion? todayCompletion =
        const _UndefinedHabitWithProgress$todayCompletion(),
    int? currentStreak,
    int? longestStreak,
    int? totalCompletedDays,
    int? missedDays,
    double? completionPercentage,
    _iilnbqx4.HabitReminder? reminder =
        const _UndefinedHabitWithProgress$reminder(),
  }) {
    return HabitWithProgress(
      habit: habit ?? this.habit.copyWith(),
      isScheduledOnDate: isScheduledOnDate ?? this.isScheduledOnDate,
      todayCompletion: todayCompletion is _isc.UndefinedSentinel
          ? this.todayCompletion?.copyWith()
          : todayCompletion,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      totalCompletedDays: totalCompletedDays ?? this.totalCompletedDays,
      missedDays: missedDays ?? this.missedDays,
      completionPercentage: completionPercentage ?? this.completionPercentage,
      reminder: reminder is _isc.UndefinedSentinel
          ? this.reminder?.copyWith()
          : reminder,
    );
  }
}
