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

/// A tracked habit configured by a user.
abstract class Habit
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Habit._({
    this.id,
    required this.userId,
    required this.name,
    this.description,
    required this.category,
    required this.frequencyType,
    this.selectedWeekdays,
    int? weeklyTargetCount,
    int? targetCount,
    this.unitLabel,
    required this.startDate,
    required this.colorHex,
    String? iconName,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
  }) : weeklyTargetCount = weeklyTargetCount ?? 1,
       targetCount = targetCount ?? 1,
       iconName = iconName ?? 'check_circle',
       isActive = isActive ?? true;

  factory Habit({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    String? description,
    required String category,
    required String frequencyType,
    List<int>? selectedWeekdays,
    int? weeklyTargetCount,
    int? targetCount,
    String? unitLabel,
    required String startDate,
    required String colorHex,
    String? iconName,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _HabitImpl;

  factory Habit.fromJson(Map<String, dynamic> jsonSerialization) {
    return Habit(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      category: jsonSerialization['category'] as String,
      frequencyType: jsonSerialization['frequencyType'] as String,
      selectedWeekdays: jsonSerialization['selectedWeekdays'] == null
          ? null
          : _i6c3nkst.Protocol().deserialize<List<int>>(
              jsonSerialization['selectedWeekdays'],
            ),
      weeklyTargetCount: jsonSerialization['weeklyTargetCount'] as int?,
      targetCount: jsonSerialization['targetCount'] as int?,
      unitLabel: jsonSerialization['unitLabel'] as String?,
      startDate: jsonSerialization['startDate'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      iconName: jsonSerialization['iconName'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Owner AuthUser UUID.
  _isc.UuidValue userId;

  /// Habit title.
  String name;

  /// Optional description or motivation.
  String? description;

  /// Category (Health, Fitness, Education, Productivity, Personal Development, Lifestyle, Other).
  String category;

  /// Frequency type: daily, weekly, weekdays, custom_weekly.
  String frequencyType;

  /// Selected weekdays (1=Mon .. 7=Sun) when frequencyType is weekdays.
  List<int>? selectedWeekdays;

  /// Target completions per week (for weekly / custom_weekly).
  int weeklyTargetCount;

  /// Target completion count per scheduled day.
  int targetCount;

  /// Optional unit label (e.g. glasses, mins, pages).
  String? unitLabel;

  /// Start date in YYYY-MM-DD format.
  String startDate;

  /// Hex color string (e.g. #2E7D32).
  String colorHex;

  /// Icon key name.
  String iconName;

  /// Whether the habit is currently active.
  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Habit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Habit copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? name,
    String? description,
    String? category,
    String? frequencyType,
    List<int>? selectedWeekdays = const _isc.$UndefinedList<int>(),
    int? weeklyTargetCount,
    int? targetCount,
    String? unitLabel,
    String? startDate,
    String? colorHex,
    String? iconName,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Habit',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      if (description != null) 'description': description,
      'category': category,
      'frequencyType': frequencyType,
      if (selectedWeekdays != null)
        'selectedWeekdays': selectedWeekdays?.toJson(),
      'weeklyTargetCount': weeklyTargetCount,
      'targetCount': targetCount,
      if (unitLabel != null) 'unitLabel': unitLabel,
      'startDate': startDate,
      'colorHex': colorHex,
      'iconName': iconName,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Habit',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      if (description != null) 'description': description,
      'category': category,
      'frequencyType': frequencyType,
      if (selectedWeekdays != null)
        'selectedWeekdays': selectedWeekdays?.toJson(),
      'weeklyTargetCount': weeklyTargetCount,
      'targetCount': targetCount,
      if (unitLabel != null) 'unitLabel': unitLabel,
      'startDate': startDate,
      'colorHex': colorHex,
      'iconName': iconName,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HabitImpl extends Habit {
  _HabitImpl({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    String? description,
    required String category,
    required String frequencyType,
    List<int>? selectedWeekdays,
    int? weeklyTargetCount,
    int? targetCount,
    String? unitLabel,
    required String startDate,
    required String colorHex,
    String? iconName,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         description: description,
         category: category,
         frequencyType: frequencyType,
         selectedWeekdays: selectedWeekdays,
         weeklyTargetCount: weeklyTargetCount,
         targetCount: targetCount,
         unitLabel: unitLabel,
         startDate: startDate,
         colorHex: colorHex,
         iconName: iconName,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Habit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Habit copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? name,
    Object? description = _Undefined,
    String? category,
    String? frequencyType,
    List<int>? selectedWeekdays = const _isc.$UndefinedList<int>(),
    int? weeklyTargetCount,
    int? targetCount,
    Object? unitLabel = _Undefined,
    String? startDate,
    String? colorHex,
    String? iconName,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Habit(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      category: category ?? this.category,
      frequencyType: frequencyType ?? this.frequencyType,
      selectedWeekdays: selectedWeekdays is _isc.UndefinedSentinel
          ? this.selectedWeekdays?.map((e0) => e0).toList()
          : selectedWeekdays,
      weeklyTargetCount: weeklyTargetCount ?? this.weeklyTargetCount,
      targetCount: targetCount ?? this.targetCount,
      unitLabel: unitLabel is String? ? unitLabel : this.unitLabel,
      startDate: startDate ?? this.startDate,
      colorHex: colorHex ?? this.colorHex,
      iconName: iconName ?? this.iconName,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
