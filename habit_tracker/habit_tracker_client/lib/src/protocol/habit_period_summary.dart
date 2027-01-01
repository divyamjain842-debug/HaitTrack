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

/// Per-habit completion progress over a week, month, or report period.
abstract class HabitPeriodSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HabitPeriodSummary._({
    required this.habit,
    required this.scheduledCount,
    required this.completedCount,
    required this.targetCount,
    required this.completionPercentage,
    required this.currentStreak,
  });

  factory HabitPeriodSummary({
    required _ico243dm.Habit habit,
    required int scheduledCount,
    required int completedCount,
    required int targetCount,
    required double completionPercentage,
    required int currentStreak,
  }) = _HabitPeriodSummaryImpl;

  factory HabitPeriodSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return HabitPeriodSummary(
      habit: _i6c3nkst.Protocol().deserialize<_ico243dm.Habit>(
        jsonSerialization['habit'],
      ),
      scheduledCount: jsonSerialization['scheduledCount'] as int,
      completedCount: jsonSerialization['completedCount'] as int,
      targetCount: jsonSerialization['targetCount'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
      currentStreak: jsonSerialization['currentStreak'] as int,
    );
  }

  _ico243dm.Habit habit;

  int scheduledCount;

  int completedCount;

  int targetCount;

  double completionPercentage;

  int currentStreak;

  /// Returns a shallow copy of this [HabitPeriodSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HabitPeriodSummary copyWith({
    _ico243dm.Habit? habit,
    int? scheduledCount,
    int? completedCount,
    int? targetCount,
    double? completionPercentage,
    int? currentStreak,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HabitPeriodSummary',
      'habit': habit.toJson(),
      'scheduledCount': scheduledCount,
      'completedCount': completedCount,
      'targetCount': targetCount,
      'completionPercentage': completionPercentage,
      'currentStreak': currentStreak,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HabitPeriodSummary',
      'habit': habit.toJsonForProtocol(),
      'scheduledCount': scheduledCount,
      'completedCount': completedCount,
      'targetCount': targetCount,
      'completionPercentage': completionPercentage,
      'currentStreak': currentStreak,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HabitPeriodSummaryImpl extends HabitPeriodSummary {
  _HabitPeriodSummaryImpl({
    required _ico243dm.Habit habit,
    required int scheduledCount,
    required int completedCount,
    required int targetCount,
    required double completionPercentage,
    required int currentStreak,
  }) : super._(
         habit: habit,
         scheduledCount: scheduledCount,
         completedCount: completedCount,
         targetCount: targetCount,
         completionPercentage: completionPercentage,
         currentStreak: currentStreak,
       );

  /// Returns a shallow copy of this [HabitPeriodSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HabitPeriodSummary copyWith({
    _ico243dm.Habit? habit,
    int? scheduledCount,
    int? completedCount,
    int? targetCount,
    double? completionPercentage,
    int? currentStreak,
  }) {
    return HabitPeriodSummary(
      habit: habit ?? this.habit.copyWith(),
      scheduledCount: scheduledCount ?? this.scheduledCount,
      completedCount: completedCount ?? this.completedCount,
      targetCount: targetCount ?? this.targetCount,
      completionPercentage: completionPercentage ?? this.completionPercentage,
      currentStreak: currentStreak ?? this.currentStreak,
    );
  }
}
