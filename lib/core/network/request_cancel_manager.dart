import 'package:dio/dio.dart';

import 'package:template/core/network/cancel_tag.dart';

class RequestCancellationManager {
  final Map<CancelTag, CancelToken> _tokens = {};

  CancelToken tokenFor(CancelTag tag) {
    final existing = _tokens[tag];
    if (existing != null && !existing.isCancelled) return existing;
    return _tokens[tag] = CancelToken();
  }

  bool isActive(CancelTag tag) {
    final token = _tokens[tag];
    return token != null && !token.isCancelled;
  }

  void cancel(CancelTag tag, [String? reason]) {
    final token = _tokens.remove(tag);
    if (token == null || token.isCancelled) return;
    token.cancel(reason ?? 'Cancelled: ${tag.name}');
  }

  /// Call on sign-out so no request from the old session lands in the new one.
  void cancelAll([String? reason]) {
    for (final token in _tokens.values) {
      if (!token.isCancelled) token.cancel(reason ?? 'Cancelled all requests');
    }
    _tokens.clear();
  }

  void prune() => _tokens.removeWhere((_, token) => token.isCancelled);
}
