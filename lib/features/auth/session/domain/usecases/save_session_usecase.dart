import 'package:template/features/auth/session/domain/entities/auth_session_entity.dart';
import 'package:template/features/auth/session/domain/repositories/token_store.dart';

class SaveSessionUseCase {
  final TokenStore _tokenStore;

  const SaveSessionUseCase(this._tokenStore);

  Future<void> call(AuthSessionEntity session) => _tokenStore.save(session);
}
