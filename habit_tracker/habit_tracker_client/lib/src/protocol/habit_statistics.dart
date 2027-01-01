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
import 'habit_completion.dart' as _iaiimrw9;

/// Detailed streak and completion statistics for a single habit.
abstract class HabitStatistics
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HabitStatistics._({
    required this.habitId,
    required this.currentStreak,
    required this.longestStreak,
    required this.totalCompletedDays,
    required this.totalScheduledDays,
    required this.missedDays,
    required this.completionPercentage,
    required this.recentCompletions,
  });

  factory HabitStatistics({
    required int habitId,
    required int currentStreak,
    required int longestStreak,
    required int totalCompletedDays,
    required int totalScheduledDays,
    required int missedDays,
    required double completionPercentage,
    required List<_iaiimrw9.HabitCompletion> recentCompletions,
  }) = _HabitStatisticsImpl;

  factory HabitStatistics.fromJson(Map<String, dynamic> jsonSerialization) {
    return HabitStatistics(
      habitId: jsonSerialization['habitId'] as int,
      currentStreak: jsonSerialization['currentStreak'] as int,
      longestStreak: jsonSerialization['longestStreak'] as int,
      totalCompletedDays: jsonSerialization['totalCompletedDays'] as int,
      totalScheduledDays: jsonSerialization['totalScheduledDays'] as int,
      missedDays: jsonSerialization['missedDays'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
      recentCompletions: _i6c3nkst.Protocol()
          .deserialize<List<_iaiimrw9.HabitCompletion>>(
            jsonSerialization['recentCompletions'],
          ),
    );
  }

  int habitId;

  int currentStreak;

  int longestStreak;

  int totalCompletedDays;

  int totalScheduledDays;

  int missedDays;

  double completionPercentage;

  List<_iaiimrw9.HabitCompletion> recentCompletions;

  /// Returns a shallow copy of this [HabitStatistics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HabitStatistics copyWith({
    int? habitId,
    int? currentStreak,
    int? longestStreak,
    int? totalCompletedDays,
    int? totalScheduledDays,
    int? missedDays,
    double? completionPercentage,
    List<_iaiimrw9.HabitCompletion>? recentCompletions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HabitStatistics',
      'habitId': habitId,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'totalCompletedDays': totalCompletedDays,
      'totalScheduledDays': totalScheduledDays,
      'missedDays': missedDays,
      'completionPercentage': completionPercentage,
      'recentCompletions': recentCompletions.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HabitStatistics',
      'habitId': habitId,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'totalCompletedDays': totalCompletedDays,
      'totalScheduledDays': totalScheduledDays,
      'missedDays': missedDays,
      'completionPercentage': completionPercentage,
      'recentCompletions': recentCompletions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HabitStatisticsImpl extends HabitStatistics {
  _HabitStatisticsImpl({
    required int habitId,
    required int currentStreak,
    required int longestStreak,
    required int totalCompletedDays,
    required int totalScheduledDays,
    required int missedDays,
    required double completionPercentage,
    required List<_iaiimrw9.HabitCompletion> recentCompletions,
  }) : super._(
         habitId: habitId,
         currentStreak: currentStreak,
         longestStreak: longestStreak,
         totalCompletedDays: totalCompletedDays,
         totalScheduledDays: totalScheduledDays,
         missedDays: missedDays,
         completionPercentage: completionPercentage,
         recentCompletions: recentCompletions,
       );

  /// Returns a shallow copy of this [HabitStatistics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HabitStatistics copyWith({
    int? habitId,
    int? currentStreak,
    int? longestStreak,
    int? totalCompletedDays,
    int? totalScheduledDays,
    int? missedDays,
    double? completionPercentage,
    List<_iaiimrw9.HabitCompletion>? recentCompletions,
  }) {
    return HabitStatistics(
      habitId: habitId ?? this.habitId,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      totalCompletedDays: totalCompletedDays ?? this.totalCompletedDays,
      totalScheduledDays: totalScheduledDays ?? this.totalScheduledDays,
      missedDays: missedDays ?? this.missedDays,
      completionPercentage: completionPercentage ?? this.completionPercentage,
      recentCompletions:
          recentCompletions ??
          this.recentCompletions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
