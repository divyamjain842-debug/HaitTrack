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
import 'habit_with_progress.dart' as _ihlk801k;

/// Summary of scheduled, completed, pending, and missed habits for a single date.
abstract class DailyProgressSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DailyProgressSummary._({
    required this.date,
    required this.totalScheduled,
    required this.completedCount,
    required this.pendingCount,
    required this.missedCount,
    required this.completionPercentage,
    required this.items,
  });

  factory DailyProgressSummary({
    required String date,
    required int totalScheduled,
    required int completedCount,
    required int pendingCount,
    required int missedCount,
    required double completionPercentage,
    required List<_ihlk801k.HabitWithProgress> items,
  }) = _DailyProgressSummaryImpl;

  factory DailyProgressSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DailyProgressSummary(
      date: jsonSerialization['date'] as String,
      totalScheduled: jsonSerialization['totalScheduled'] as int,
      completedCount: jsonSerialization['completedCount'] as int,
      pendingCount: jsonSerialization['pendingCount'] as int,
      missedCount: jsonSerialization['missedCount'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
      items: _i6c3nkst.Protocol()
          .deserialize<List<_ihlk801k.HabitWithProgress>>(
            jsonSerialization['items'],
          ),
    );
  }

  String date;

  int totalScheduled;

  int completedCount;

  int pendingCount;

  int missedCount;

  double completionPercentage;

  List<_ihlk801k.HabitWithProgress> items;

  /// Returns a shallow copy of this [DailyProgressSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DailyProgressSummary copyWith({
    String? date,
    int? totalScheduled,
    int? completedCount,
    int? pendingCount,
    int? missedCount,
    double? completionPercentage,
    List<_ihlk801k.HabitWithProgress>? items,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DailyProgressSummary',
      'date': date,
      'totalScheduled': totalScheduled,
      'completedCount': completedCount,
      'pendingCount': pendingCount,
      'missedCount': missedCount,
      'completionPercentage': completionPercentage,
      'items': items.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DailyProgressSummary',
      'date': date,
      'totalScheduled': totalScheduled,
      'completedCount': completedCount,
      'pendingCount': pendingCount,
      'missedCount': missedCount,
      'completionPercentage': completionPercentage,
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DailyProgressSummaryImpl extends DailyProgressSummary {
  _DailyProgressSummaryImpl({
    required String date,
    required int totalScheduled,
    required int completedCount,
    required int pendingCount,
    required int missedCount,
    required double completionPercentage,
    required List<_ihlk801k.HabitWithProgress> items,
  }) : super._(
         date: date,
         totalScheduled: totalScheduled,
         completedCount: completedCount,
         pendingCount: pendingCount,
         missedCount: missedCount,
         completionPercentage: completionPercentage,
         items: items,
       );

  /// Returns a shallow copy of this [DailyProgressSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DailyProgressSummary copyWith({
    String? date,
    int? totalScheduled,
    int? completedCount,
    int? pendingCount,
    int? missedCount,
    double? completionPercentage,
    List<_ihlk801k.HabitWithProgress>? items,
  }) {
    return DailyProgressSummary(
      date: date ?? this.date,
      totalScheduled: totalScheduled ?? this.totalScheduled,
      completedCount: completedCount ?? this.completedCount,
      pendingCount: pendingCount ?? this.pendingCount,
      missedCount: missedCount ?? this.missedCount,
      completionPercentage: completionPercentage ?? this.completionPercentage,
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
    );
  }
}
