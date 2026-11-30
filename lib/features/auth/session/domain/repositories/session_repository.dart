import 'package:template/core/error/result.dart';
import 'package:template/features/auth/session/domain/entities/auth_session_entity.dart';

abstract interface class SessionRepository {
  Future<Result<AuthSessionEntity>> refresh(String refreshToken);
}
