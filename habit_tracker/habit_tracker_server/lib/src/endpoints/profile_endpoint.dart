import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart'
    hide UserProfile;

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/habit_validation.dart';

/// Authenticated endpoint for reading and updating the current user's profile
/// and global reminder preferences.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the authenticated user's profile, auto-initializing if absent.
  Future<UserProfile> getProfile(Session session) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) return existing;

    final coreProfile =
        await AuthServices.instance.userProfiles.maybeFindUserProfileByUserId(
      session,
      authUserId,
    );
    final now = DateTime.now().toUtc();
    return UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        fullName: coreProfile?.fullName ?? coreProfile?.userName ?? 'Habit User',
        email: coreProfile?.email ?? 'user@habittrack.local',
        dailyGoalTarget: 5,
        timezone: 'UTC',
        notificationsEnabled: true,
        defaultReminderTime: '08:00',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Updates the authenticated user's profile and notification settings.
  Future<UserProfile> updateProfile(
    Session session, {
    required String fullName,
    String? bio,
    required int dailyGoalTarget,
    required String timezone,
    required bool notificationsEnabled,
    required String defaultReminderTime,
  }) async {
    final trimmedName = fullName.trim();
    if (trimmedName.isEmpty) {
      throw AppException(
        message: 'Full name cannot be empty.',
        code: 'VALIDATION_ERROR',
      );
    }
    if (dailyGoalTarget < 1 || dailyGoalTarget > 30) {
      throw AppException(
        message: 'Daily goal target must be between 1 and 30.',
        code: 'VALIDATION_ERROR',
      );
    }
    HabitValidation.validateTimeString(defaultReminderTime);

    final profile = await getProfile(session);
    profile
      ..fullName = trimmedName
      ..bio = bio?.trim().isEmpty == true ? null : bio?.trim()
      ..dailyGoalTarget = dailyGoalTarget
      ..timezone = timezone.trim().isEmpty ? 'UTC' : timezone.trim()
      ..notificationsEnabled = notificationsEnabled
      ..defaultReminderTime = defaultReminderTime
      ..updatedAt = DateTime.now().toUtc();

    return UserProfile.db.updateRow(session, profile);
  }
}
