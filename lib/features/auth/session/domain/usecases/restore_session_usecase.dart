import 'package:template/features/auth/session/domain/entities/auth_session_entity.dart';
import 'package:template/features/auth/session/domain/repositories/token_store.dart';

class RestoreSessionUseCase {
  final TokenStore _tokenStore;

  const RestoreSessionUseCase(this._tokenStore);

  Future<AuthSessionEntity?> call() => _tokenStore.restore();
}
