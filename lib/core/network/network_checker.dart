import 'dart:async';
import 'dart:io';

import 'package:template/core/network/connectivity_probe.dart';

/// DNS-based [ConnectivityProbe]. Results are cached briefly so it can run
/// before every request.
class NetworkChecker implements ConnectivityProbe {
  final List<String> hosts;
  final Duration cacheFor;
  final Duration timeout;

  NetworkChecker({
    this.hosts = const ['cloudflare.com', 'google.com', 'apple.com'],
    this.cacheFor = const Duration(seconds: 3),
    this.timeout = const Duration(seconds: 4),
  });

  final StreamController<bool> _controller = StreamController<bool>.broadcast();

  bool? _cached;
  DateTime? _cachedAt;
  Future<bool>? _inFlight;

  @override
  Future<bool> get isConnected {
    final at = _cachedAt;
    final cached = _cached;
    if (cached != null &&
        at != null &&
        DateTime.now().difference(at) < cacheFor) {
      return Future.value(cached);
    }
    return _inFlight ??= _probe().whenComplete(() => _inFlight = null);
  }

  @override
  Stream<bool> get onStatusChange => _controller.stream;

  void invalidate() {
    _cached = null;
    _cachedAt = null;
  }

  Future<bool> _probe() async {
    final result = await _anyHostResolves();
    final changed = _cached != result;
    _cached = result;
    _cachedAt = DateTime.now();
    if (changed && !_controller.isClosed) _controller.add(result);
    return result;
  }

  Future<bool> _anyHostResolves() {
    if (hosts.isEmpty) return Future.value(true);
    final completer = Completer<bool>();
    var remaining = hosts.length;

    void reportFailure() {
      if (--remaining == 0 && !completer.isCompleted) completer.complete(false);
    }

    for (final host in hosts) {
      unawaited(
        InternetAddress.lookup(host).timeout(timeout).then((addresses) {
          if (addresses.isNotEmpty && addresses.first.rawAddress.isNotEmpty) {
            if (!completer.isCompleted) completer.complete(true);
          } else {
            reportFailure();
          }
        }, onError: (Object _, StackTrace _) => reportFailure()),
      );
    }

    return completer.future;
  }

  @override
  void dispose() {
    if (!_controller.isClosed) _controller.close();
  }
}
