import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import 'package:template/core/network/connectivity_probe.dart';
import 'package:template/core/network/network_checker.dart';

/// Push-based [ConnectivityProbe]. connectivity_plus only reports the
/// interface (captive wifi counts as "connected"), so reachability is
/// confirmed with [NetworkChecker].
class ConnectivityService implements ConnectivityProbe {
  final Connectivity _connectivity;
  final NetworkChecker _reachability;

  ConnectivityService({
    Connectivity? connectivity,
    NetworkChecker? reachability,
  }) : _connectivity = connectivity ?? Connectivity(),
       _reachability = reachability ?? NetworkChecker();

  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  StreamSubscription<bool>? _reachabilitySubscription;
  Timer? _pollTimer;
  bool _started = false;

  static const Duration _pollInterval = Duration(seconds: 4);

  void _start() {
    if (_started) return;
    _started = true;

    _reachabilitySubscription = _reachability.onStatusChange.listen(_emit);
    _subscription = _connectivity.onConnectivityChanged.listen((results) async {
      _reachability.invalidate();
      if (!_hasInterface(results)) return _emit(false);
      _emit(await _reachability.isConnected);
    });
  }

  void _emit(bool reachable) {
    if (!_controller.isClosed) _controller.add(reachable);
    // Interface events don't fire for an ISP outage, so poll while offline.
    if (reachable) {
      _pollTimer?.cancel();
      _pollTimer = null;
    } else {
      _pollTimer ??= Timer.periodic(_pollInterval, (_) {
        _reachability.invalidate();
        unawaited(_reachability.isConnected);
      });
    }
  }

  @override
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    if (!_hasInterface(results)) return false;
    return _reachability.isConnected;
  }

  @override
  Stream<bool> get onStatusChange {
    _start();
    return _controller.stream;
  }

  static bool _hasInterface(List<ConnectivityResult> results) =>
      results.any((r) => r != ConnectivityResult.none);

  @override
  void dispose() {
    _pollTimer?.cancel();
    _subscription?.cancel();
    _reachabilitySubscription?.cancel();
    _reachability.dispose();
    if (!_controller.isClosed) _controller.close();
  }
}
