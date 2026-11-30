import 'package:dio/dio.dart';

import 'package:template/core/network/request_options_keys.dart';

/// A body that is safe to send a second time. A replayed FormData uploads zero
/// bytes while the request still succeeds, so it must be rebuilt.
Future<dynamic> rebuildRequestBody(RequestOptions options) async {
  final data = options.data;
  if (data is! FormData) return data;

  final builder = options.extra[RequestKeys.formDataBuilder];
  if (builder is Future<FormData> Function()) return builder();
  if (builder is FormData Function()) return builder();

  return data.clone();
}
