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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Calendar day status summary for monthly heatmap and calendar views.
abstract class CalendarDaySummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalendarDaySummary._({
    required this.date,
    required this.scheduledCount,
    required this.completedCount,
    required this.missedCount,
    required this.pendingCount,
    required this.completionPercentage,
    required this.status,
  });

  factory CalendarDaySummary({
    required String date,
    required int scheduledCount,
    required int completedCount,
    required int missedCount,
    required int pendingCount,
    required double completionPercentage,
    required String status,
  }) = _CalendarDaySummaryImpl;

  factory CalendarDaySummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return CalendarDaySummary(
      date: jsonSerialization['date'] as String,
      scheduledCount: jsonSerialization['scheduledCount'] as int,
      completedCount: jsonSerialization['completedCount'] as int,
      missedCount: jsonSerialization['missedCount'] as int,
      pendingCount: jsonSerialization['pendingCount'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
      status: jsonSerialization['status'] as String,
    );
  }

  String date;

  int scheduledCount;

  int completedCount;

  int missedCount;

  int pendingCount;

  double completionPercentage;

  /// Status value: completed, partial, missed, pending, or none.
  String status;

  /// Returns a shallow copy of this [CalendarDaySummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarDaySummary copyWith({
    String? date,
    int? scheduledCount,
    int? completedCount,
    int? missedCount,
    int? pendingCount,
    double? completionPercentage,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CalendarDaySummary',
      'date': date,
      'scheduledCount': scheduledCount,
      'completedCount': completedCount,
      'missedCount': missedCount,
      'pendingCount': pendingCount,
      'completionPercentage': completionPercentage,
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CalendarDaySummary',
      'date': date,
      'scheduledCount': scheduledCount,
      'completedCount': completedCount,
      'missedCount': missedCount,
      'pendingCount': pendingCount,
      'completionPercentage': completionPercentage,
      'status': status,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarDaySummaryImpl extends CalendarDaySummary {
  _CalendarDaySummaryImpl({
    required String date,
    required int scheduledCount,
    required int completedCount,
    required int missedCount,
    required int pendingCount,
    required double completionPercentage,
    required String status,
  }) : super._(
         date: date,
         scheduledCount: scheduledCount,
         completedCount: completedCount,
         missedCount: missedCount,
         pendingCount: pendingCount,
         completionPercentage: completionPercentage,
         status: status,
       );

  /// Returns a shallow copy of this [CalendarDaySummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarDaySummary copyWith({
    String? date,
    int? scheduledCount,
    int? completedCount,
    int? missedCount,
    int? pendingCount,
    double? completionPercentage,
    String? status,
  }) {
    return CalendarDaySummary(
      date: date ?? this.date,
      scheduledCount: scheduledCount ?? this.scheduledCount,
      completedCount: completedCount ?? this.completedCount,
      missedCount: missedCount ?? this.missedCount,
      pendingCount: pendingCount ?? this.pendingCount,
      completionPercentage: completionPercentage ?? this.completionPercentage,
      status: status ?? this.status,
    );
  }
}
