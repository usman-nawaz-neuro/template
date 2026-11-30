/// Keys for `RequestOptions.extra`.
abstract final class RequestKeys {
  const RequestKeys._();

  /// A [CancelTag] grouping this request with its peers.
  static const cancelTag = 'cancelTag';

  /// `true`: no Authorization header and no refresh on 401.
  static const skipAuth = 'skipAuth';

  /// `true`: retry this POST/PATCH even though HTTP says it is not idempotent.
  static const idempotent = 'idempotent';

  static const skipConnectivityCheck = 'skipConnectivityCheck';

  /// `Future<FormData> Function()`. Required for multipart requests that must
  /// survive a retry, because FormData is a single-use stream.
  static const formDataBuilder = 'formDataBuilder';

  static const retryAttempt = '_retryAttempt';
}
