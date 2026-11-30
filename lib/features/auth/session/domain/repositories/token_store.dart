import 'package:template/features/auth/session/domain/entities/auth_session_entity.dart';

/// [current] is synchronous because the auth interceptor reads it on every
/// request; [restore] loads it once at startup.
abstract interface class TokenStore {
  AuthSessionEntity? get current;

  Future<AuthSessionEntity?> restore();

  Future<void> save(AuthSessionEntity session);

  Future<void> clear();
}
