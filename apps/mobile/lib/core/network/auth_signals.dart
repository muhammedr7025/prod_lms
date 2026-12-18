import 'dart:async';

/// What the network layer learned about the session from a response, for the
/// session controller to act on (route to sign-in, to the password screen…).
enum AuthSignal { sessionEnded, passwordChangeRequired, twoFactorRequired }

/// Broadcasts [AuthSignal]s from interceptors to the session controller
/// without the network layer depending on presentation code.
class AuthSignals {
  final _controller = StreamController<AuthSignal>.broadcast();

  Stream<AuthSignal> get stream => _controller.stream;

  void emit(AuthSignal signal) {
    if (!_controller.isClosed) _controller.add(signal);
  }

  Future<void> dispose() => _controller.close();
}
