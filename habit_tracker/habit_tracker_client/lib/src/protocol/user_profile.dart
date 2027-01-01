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

/// User profile and application preferences linked to an authenticated Serverpod user.
abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.authUserId,
    required this.fullName,
    required this.email,
    this.bio,
    int? dailyGoalTarget,
    String? timezone,
    bool? notificationsEnabled,
    String? defaultReminderTime,
    required this.createdAt,
    required this.updatedAt,
  }) : dailyGoalTarget = dailyGoalTarget ?? 5,
       timezone = timezone ?? 'UTC',
       notificationsEnabled = notificationsEnabled ?? true,
       defaultReminderTime = defaultReminderTime ?? '08:00';

  factory UserProfile({
    int? id,
    required _isc.UuidValue authUserId,
    required String fullName,
    required String email,
    String? bio,
    int? dailyGoalTarget,
    String? timezone,
    bool? notificationsEnabled,
    String? defaultReminderTime,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      bio: jsonSerialization['bio'] as String?,
      dailyGoalTarget: jsonSerialization['dailyGoalTarget'] as int?,
      timezone: jsonSerialization['timezone'] as String?,
      notificationsEnabled: jsonSerialization['notificationsEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['notificationsEnabled'],
            ),
      defaultReminderTime: jsonSerialization['defaultReminderTime'] as String?,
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

  /// The authenticated Serverpod AuthUser UUID.
  _isc.UuidValue authUserId;

  /// Display name shown on the dashboard and profile.
  String fullName;

  /// User email address.
  String email;

  /// Optional short motivational bio or motto.
  String? bio;

  /// Target number of daily habits the user aims to complete.
  int dailyGoalTarget;

  /// IANA timezone identifier or label.
  String timezone;

  /// Global reminder toggle.
  bool notificationsEnabled;

  /// Default daily reminder time in HH:mm (24h) format.
  String defaultReminderTime;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    String? fullName,
    String? email,
    String? bio,
    int? dailyGoalTarget,
    String? timezone,
    bool? notificationsEnabled,
    String? defaultReminderTime,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'fullName': fullName,
      'email': email,
      if (bio != null) 'bio': bio,
      'dailyGoalTarget': dailyGoalTarget,
      'timezone': timezone,
      'notificationsEnabled': notificationsEnabled,
      'defaultReminderTime': defaultReminderTime,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'fullName': fullName,
      'email': email,
      if (bio != null) 'bio': bio,
      'dailyGoalTarget': dailyGoalTarget,
      'timezone': timezone,
      'notificationsEnabled': notificationsEnabled,
      'defaultReminderTime': defaultReminderTime,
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

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    required String fullName,
    required String email,
    String? bio,
    int? dailyGoalTarget,
    String? timezone,
    bool? notificationsEnabled,
    String? defaultReminderTime,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         fullName: fullName,
         email: email,
         bio: bio,
         dailyGoalTarget: dailyGoalTarget,
         timezone: timezone,
         notificationsEnabled: notificationsEnabled,
         defaultReminderTime: defaultReminderTime,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    String? fullName,
    String? email,
    Object? bio = _Undefined,
    int? dailyGoalTarget,
    String? timezone,
    bool? notificationsEnabled,
    String? defaultReminderTime,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      bio: bio is String? ? bio : this.bio,
      dailyGoalTarget: dailyGoalTarget ?? this.dailyGoalTarget,
      timezone: timezone ?? this.timezone,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      defaultReminderTime: defaultReminderTime ?? this.defaultReminderTime,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
