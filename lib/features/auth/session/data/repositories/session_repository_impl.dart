import 'package:dio/dio.dart';

import 'package:template/core/api/api_endpoints.dart';
import 'package:template/core/error/result.dart';
import 'package:template/core/network/base_repository.dart';
import 'package:template/core/network/request_options_keys.dart';
import 'package:template/core/utils/json.dart';
import 'package:template/features/auth/session/data/models/auth_session_model.dart';
import 'package:template/features/auth/session/domain/entities/auth_session_entity.dart';
import 'package:template/features/auth/session/domain/repositories/session_repository.dart';

class SessionRepositoryImpl with BaseRepository implements SessionRepository {
  /// A client without AuthInterceptor or retry, so refresh can't recurse and a
  /// rotating refresh token is never spent twice.
  final Dio _dio;

  SessionRepositoryImpl(this._dio);

  @override
  Future<Result<AuthSessionEntity>> refresh(String refreshToken) =>
      guard(() async {
        final response = await _dio.post<dynamic>(
          ApiEndpoints.refreshToken,
          data: {'refresh_token': refreshToken},
          options: Options(extra: {RequestKeys.skipAuth: true}),
        );
        return AuthSessionModel.fromJson(Json.map(response.data)).toEntity();
      });
}
