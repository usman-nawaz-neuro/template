import 'dart:async';

enum AuthEvent { sessionExpired }

/// One-way channel from the auth interceptor, which has no BuildContext, to
/// the widget tree.
class AuthEventBus {
  final _controller = StreamController<AuthEvent>.broadcast();

  Stream<AuthEvent> get stream => _controller.stream;

  void emit(AuthEvent event) {
    if (!_controller.isClosed) _controller.add(event);
  }

  Future<void> dispose() => _controller.close();
}
