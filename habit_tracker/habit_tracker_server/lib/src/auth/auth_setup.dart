import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

/// Configures Serverpod authentication services (JWT token manager and email IDP).
void configureAuthServices(Serverpod pod) {
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: (
          session, {
          required email,
          required accountRequestId,
          required verificationCode,
          required transaction,
        }) {
          session.log(
            'Registration verification code for $email: $verificationCode',
            level: LogLevel.info,
          );
        },
        sendPasswordResetVerificationCode: (
          session, {
          required email,
          required passwordResetRequestId,
          required verificationCode,
          required transaction,
        }) {
          session.log(
            'Password reset verification code for $email: $verificationCode',
            level: LogLevel.info,
          );
        },
      ),
    ],
  );
}
