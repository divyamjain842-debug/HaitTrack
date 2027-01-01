import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart'
    hide UserProfile;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';

/// Custom authentication endpoint handling registration, login, and logout
/// using Serverpod's official `AuthServices` and `EmailIdp` security utilities.
class HabitAuthEndpoint extends Endpoint {
  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  /// Registers a new user with email and password, creates their Serverpod auth
  /// account and Habit Tracker [UserProfile], and returns a signed JWT [AuthSuccess].
  Future<AuthSuccess> register(
    Session session, {
    required String fullName,
    required String email,
    required String password,
    String timezone = 'UTC',
  }) async {
    final trimmedName = fullName.trim();
    final normalizedEmail = email.trim().toLowerCase();

    if (trimmedName.isEmpty) {
      throw AppException(
        message: 'Full name is required.',
        code: 'VALIDATION_ERROR',
      );
    }
    if (!_emailRegex.hasMatch(normalizedEmail)) {
      throw AppException(
        message: 'Please enter a valid email address.',
        code: 'VALIDATION_ERROR',
      );
    }
    if (password.length < 8 || password != password.trim()) {
      throw AppException(
        message:
            'Password must be at least 8 characters with no leading or trailing spaces.',
        code: 'VALIDATION_ERROR',
      );
    }

    final emailIdp = AuthServices.instance.emailIdp;
    final existingAccount = await emailIdp.admin.findAccount(
      session,
      email: normalizedEmail,
    );
    if (existingAccount != null) {
      throw AppException(
        message: 'An account with this email already exists.',
        code: 'EMAIL_EXISTS',
      );
    }

    return session.db.transaction((transaction) async {
      final authUser = await AuthServices.instance.authUsers.create(
        session,
        transaction: transaction,
      );

      await emailIdp.admin.createEmailAuthentication(
        session,
        authUserId: authUser.id,
        email: normalizedEmail,
        password: password,
        transaction: transaction,
      );

      await AuthServices.instance.userProfiles.createUserProfile(
        session,
        authUser.id,
        UserProfileData(
          userName: trimmedName,
          fullName: trimmedName,
          email: normalizedEmail,
        ),
        transaction: transaction,
      );

      final now = DateTime.now().toUtc();
      await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserId: authUser.id,
          fullName: trimmedName,
          email: normalizedEmail,
          dailyGoalTarget: 5,
          timezone: timezone.trim().isEmpty ? 'UTC' : timezone.trim(),
          notificationsEnabled: true,
          defaultReminderTime: '08:00',
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      return AuthServices.instance.tokenManager.issueToken(
        session,
        authUserId: authUser.id,
        method: emailIdp.method,
        scopes: authUser.scopes,
        transaction: transaction,
      );
    });
  }

  /// Authenticates an existing user via email and password and returns an [AuthSuccess].
  Future<AuthSuccess> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (!_emailRegex.hasMatch(normalizedEmail) || password.isEmpty) {
      throw AppException(
        message: 'Email and password are required.',
        code: 'VALIDATION_ERROR',
      );
    }

    try {
      final authSuccess = await AuthServices.instance.emailIdp.login(
        session,
        email: normalizedEmail,
        password: password,
      );

      // Ensure a UserProfile row exists even if the account was created via EmailIdpEndpoint.
      final existingProfile = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authSuccess.authUserId),
      );
      if (existingProfile == null) {
        final now = DateTime.now().toUtc();
        await UserProfile.db.insertRow(
          session,
          UserProfile(
            authUserId: authSuccess.authUserId,
            fullName: normalizedEmail.split('@').first,
            email: normalizedEmail,
            dailyGoalTarget: 5,
            timezone: 'UTC',
            notificationsEnabled: true,
            defaultReminderTime: '08:00',
            createdAt: now,
            updatedAt: now,
          ),
        );
      }

      return authSuccess;
    } on EmailAccountLoginException catch (e) {
      final message = switch (e.reason) {
        EmailAccountLoginExceptionReason.invalidCredentials =>
          'Invalid email or password.',
        EmailAccountLoginExceptionReason.tooManyAttempts =>
          'Too many failed login attempts. Please wait a few minutes and try again.',
        _ => 'Unable to sign in. Please check your credentials.',
      };
      throw AppException(message: message, code: 'LOGIN_FAILED');
    } on AuthUserBlockedException {
      throw AppException(
        message: 'This account has been blocked.',
        code: 'ACCOUNT_BLOCKED',
      );
    }
  }

  /// Signs out the current authenticated device token on the server.
  Future<bool> logout(Session session) async {
    final authId = session.authenticated?.authId;
    if (authId == null) return false;
    await AuthServices.instance.tokenManager.revokeToken(
      session,
      tokenId: authId,
    );
    return true;
  }
}
