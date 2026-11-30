import 'dart:async';

import 'package:template/core/error/result.dart';
import 'package:template/features/auth/session/data/auth_event_bus.dart';
import 'package:template/features/auth/session/domain/repositories/session_repository.dart';
import 'package:template/features/auth/session/domain/repositories/token_store.dart';

/// Refreshes once however many requests 401 together. [_inFlight] is static so
/// the single flight holds across every Dio client.
class SessionRefresher {
  final TokenStore _tokenStore;
  final SessionRepository _sessionRepository;
  final AuthEventBus _events;

  SessionRefresher(this._tokenStore, this._sessionRepository, this._events);

  static Future<bool>? _inFlight;

  Future<bool> refresh() async {
    final refreshToken = _tokenStore.current?.refreshToken;
    if (refreshToken == null || refreshToken.isEmpty) {
      await endSession();
      return false;
    }
    return _inFlight ??= _performRefresh(refreshToken)
        .whenComplete(() => _inFlight = null);
  }

  Future<bool> _performRefresh(String refreshToken) async {
    switch (await _sessionRepository.refresh(refreshToken)) {
      case Success(:final data):
        await _tokenStore.save(data);
        return true;
      case Err():
        await endSession();
        return false;
    }
  }

  Future<void> endSession() async {
    await _tokenStore.clear();
    _events.emit(AuthEvent.sessionExpired);
  }
}
