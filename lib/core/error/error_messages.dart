/// Fallback copy for failures the server did not describe.
/// Subclass and assign to `ErrorMapper.messages` to localise.
class ErrorMessages {
  const ErrorMessages();

  String get fallback => 'Something went wrong. Please try again.';

  String get noConnection =>
      'No internet connection. Check your network and try again.';

  String get timeout => 'The request timed out. Please try again.';

  String get unstableNetwork => 'Network is unstable. Please try again.';

  String get cancelled => 'Request cancelled.';

  String get unauthorized => 'Your session has expired. Please sign in again.';

  String get forbidden => 'You do not have permission to do that.';

  String get notFound => 'We could not find what you were looking for.';

  String get validation => 'Please check the highlighted fields.';

  String get paymentRequired => 'Payment is required to continue.';

  String get rateLimited => 'Too many requests. Please wait a moment.';

  String get server => 'Our server had a problem. Please try again shortly.';

  String get badCertificate => 'Could not establish a secure connection.';
}
