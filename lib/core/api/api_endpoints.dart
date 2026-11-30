/// Paths relative to `AppConfig.baseUrl`.
abstract final class ApiEndpoints {
  const ApiEndpoints._();

  // TODO(new_project_creation): replace with your refresh endpoint.
  static const refreshToken = 'auth/token/refresh/';

  static const posts = 'posts';
}
