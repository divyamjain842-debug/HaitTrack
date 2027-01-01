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

/// Completion analytics aggregated by habit category.
abstract class CategoryStat
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoryStat._({
    required this.category,
    required this.habitCount,
    required this.completedCount,
    required this.scheduledCount,
    required this.completionPercentage,
  });

  factory CategoryStat({
    required String category,
    required int habitCount,
    required int completedCount,
    required int scheduledCount,
    required double completionPercentage,
  }) = _CategoryStatImpl;

  factory CategoryStat.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryStat(
      category: jsonSerialization['category'] as String,
      habitCount: jsonSerialization['habitCount'] as int,
      completedCount: jsonSerialization['completedCount'] as int,
      scheduledCount: jsonSerialization['scheduledCount'] as int,
      completionPercentage: (jsonSerialization['completionPercentage'] as num)
          .toDouble(),
    );
  }

  String category;

  int habitCount;

  int completedCount;

  int scheduledCount;

  double completionPercentage;

  /// Returns a shallow copy of this [CategoryStat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoryStat copyWith({
    String? category,
    int? habitCount,
    int? completedCount,
    int? scheduledCount,
    double? completionPercentage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryStat',
      'category': category,
      'habitCount': habitCount,
      'completedCount': completedCount,
      'scheduledCount': scheduledCount,
      'completionPercentage': completionPercentage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryStat',
      'category': category,
      'habitCount': habitCount,
      'completedCount': completedCount,
      'scheduledCount': scheduledCount,
      'completionPercentage': completionPercentage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategoryStatImpl extends CategoryStat {
  _CategoryStatImpl({
    required String category,
    required int habitCount,
    required int completedCount,
    required int scheduledCount,
    required double completionPercentage,
  }) : super._(
         category: category,
         habitCount: habitCount,
         completedCount: completedCount,
         scheduledCount: scheduledCount,
         completionPercentage: completionPercentage,
       );

  /// Returns a shallow copy of this [CategoryStat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoryStat copyWith({
    String? category,
    int? habitCount,
    int? completedCount,
    int? scheduledCount,
    double? completionPercentage,
  }) {
    return CategoryStat(
      category: category ?? this.category,
      habitCount: habitCount ?? this.habitCount,
      completedCount: completedCount ?? this.completedCount,
      scheduledCount: scheduledCount ?? this.scheduledCount,
      completionPercentage: completionPercentage ?? this.completionPercentage,
    );
  }
}
