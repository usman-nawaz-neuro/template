import 'package:template/core/utils/json.dart';
import 'package:template/features/auth/session/domain/entities/auth_session_entity.dart';

class AuthSessionModel {
  final String accessToken;
  final String refreshToken;

  const AuthSessionModel({
    required this.accessToken,
    required this.refreshToken,
  });

  // TODO(new_project_creation): match your backend's token keys.
  factory AuthSessionModel.fromJson(Map<String, dynamic> json) =>
      AuthSessionModel(
        accessToken: Json.str(json['access_token']),
        refreshToken: Json.str(json['refresh_token']),
      );

  factory AuthSessionModel.fromEntity(AuthSessionEntity entity) =>
      AuthSessionModel(
        accessToken: entity.accessToken,
        refreshToken: entity.refreshToken,
      );

  Map<String, dynamic> toJson() => {
    'access_token': accessToken,
    'refresh_token': refreshToken,
  };

  AuthSessionEntity toEntity() =>
      AuthSessionEntity(accessToken: accessToken, refreshToken: refreshToken);
}
