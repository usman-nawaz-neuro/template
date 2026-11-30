import 'package:equatable/equatable.dart';

class AuthSessionEntity extends Equatable {
  final String accessToken;
  final String refreshToken;

  const AuthSessionEntity({
    required this.accessToken,
    required this.refreshToken,
  });

  bool get isUsable => accessToken.isNotEmpty && refreshToken.isNotEmpty;

  @override
  List<Object?> get props => [accessToken, refreshToken];
}
