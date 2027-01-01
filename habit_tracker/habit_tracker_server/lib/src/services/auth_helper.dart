import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' show AuthenticationInfoAuthUserId;

import '../generated/protocol.dart';

/// Helper utilities for enforcing authentication and ownership in endpoints.
abstract final class AuthHelper {
  /// Returns the authenticated user's UUID or throws an unauthorized [AppException].
  static UuidValue requireAuthUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw AppException(
        message: 'Authentication required. Please sign in to continue.',
        code: 'UNAUTHORIZED',
      );
    }
    return authInfo.authUserId;
  }
}
