import 'package:dio/dio.dart';

import 'package:template/core/utils/app_logger.dart';

/// Debug-only and redacted: tokens and passwords print as `***`.
class AppLogInterceptor extends Interceptor {
  final bool logBodies;

  const AppLogInterceptor({this.logBodies = true});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.d('→ ${options.method} ${options.uri}');
    if (options.headers.isNotEmpty) {
      AppLogger.d('Headers: ${AppLogger.format(options.headers)}');
    }
    if (logBodies && options.data != null) {
      AppLogger.d('Body: ${_describeBody(options.data)}');
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final options = response.requestOptions;
    AppLogger.d('← [${response.statusCode}] ${options.method} ${options.uri}');
    if (logBodies) AppLogger.d(AppLogger.format(response.data));
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    AppLogger.w(
      '✕ [${err.response?.statusCode ?? err.type.name}] '
      '${options.method} ${options.uri}',
    );
    final data = err.response?.data;
    if (data != null) AppLogger.w(AppLogger.format(data));
    handler.next(err);
  }

  String _describeBody(dynamic data) {
    if (data is! FormData) return AppLogger.format(data);
    return AppLogger.format({
      'fields': {for (final f in data.fields) f.key: f.value},
      'files': [
        for (final f in data.files)
          {
            'key': f.key,
            'filename': f.value.filename,
            'length': f.value.length,
          },
      ],
    });
  }
}
