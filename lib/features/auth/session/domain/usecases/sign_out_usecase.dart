import 'package:template/core/network/request_cancel_manager.dart';
import 'package:template/features/auth/session/domain/repositories/token_store.dart';

class SignOutUseCase {
  final TokenStore _tokenStore;
  final RequestCancellationManager _cancelManager;

  const SignOutUseCase(this._tokenStore, this._cancelManager);

  Future<void> call() async {
    _cancelManager.cancelAll();
    await _tokenStore.clear();
  }
}
