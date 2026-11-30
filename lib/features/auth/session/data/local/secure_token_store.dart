import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:template/core/utils/json.dart';
import 'package:template/features/auth/session/data/models/auth_session_model.dart';
import 'package:template/features/auth/session/domain/entities/auth_session_entity.dart';
import 'package:template/features/auth/session/domain/repositories/token_store.dart';

/// One JSON blob under one key, so a session is never half-written.
class SecureTokenStore implements TokenStore {
  final FlutterSecureStorage _storage;

  SecureTokenStore({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _key = 'auth.session';

  AuthSessionEntity? _current;

  @override
  AuthSessionEntity? get current => _current;

  @override
  Future<AuthSessionEntity?> restore() async {
    // A corrupt keystore entry must sign the user out, not crash the launch.
    try {
      final raw = await _storage.read(key: _key);
      if (raw == null || raw.trim().isEmpty) return null;

      final session = AuthSessionModel.fromJson(Json.map(jsonDecode(raw)))
          .toEntity();
      if (!session.isUsable) {
        await clear();
        return null;
      }
      return _current = session;
    } catch (_) {
      await clear();
      return null;
    }
  }

  @override
  Future<void> save(AuthSessionEntity session) async {
    _current = session;
    await _storage.write(
      key: _key,
      value: jsonEncode(AuthSessionModel.fromEntity(session).toJson()),
    );
  }

  @override
  Future<void> clear() async {
    _current = null;
    await _storage.delete(key: _key);
  }
}
