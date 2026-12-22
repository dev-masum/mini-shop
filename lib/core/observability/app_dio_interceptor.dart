import 'package:dio/dio.dart';

import 'analytics_tracker.dart';
import 'app_logger.dart';

/// Logs live Dio HTTP requests, responses, timing, and errors once.
/// Sensitive headers are redacted so this remains safe if auth is added later.
class AppDioInterceptor extends Interceptor {
  AppDioInterceptor(
    this._logger,
    this._analytics, {
    this.logResponseSummary = true,
  });

  final AppLogger _logger;
  final AnalyticsTracker _analytics;
  final bool logResponseSummary;

  static const _tag = 'DIO';
  static const _startTimeKey = '__request_start_time__';
  static const _sensitiveHeaders = {'authorization', 'cookie', 'x-api-key'};

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startTimeKey] = DateTime.now().millisecondsSinceEpoch;

    final safeHeaders = <String, dynamic>{
      for (final entry in options.headers.entries)
        entry.key: _sensitiveHeaders.contains(entry.key.toLowerCase())
            ? '***REDACTED***'
            : entry.value,
    };

    _logger.debug(
      _tag,
      '--> ${options.method} ${options.path}',
      data: {
        if (options.queryParameters.isNotEmpty) 'query': options.queryParameters,
        if (safeHeaders.isNotEmpty) 'headers': safeHeaders,
      },
    );
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final elapsedMs = _elapsedMs(response.requestOptions);
    final summary = logResponseSummary ? _summarize(response.data) : null;

    _logger.info(
      _tag,
      '<-- ${response.statusCode} ${response.requestOptions.method} '
      '${response.requestOptions.path} (${elapsedMs}ms)',
      data: summary,
    );

    _analytics.trackEvent(
      'api_response',
      parameters: {
        'method': response.requestOptions.method,
        'path': response.requestOptions.path,
        'status_code': response.statusCode,
        'duration_ms': elapsedMs,
      },
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final elapsedMs = _elapsedMs(err.requestOptions);

    if (err.type == DioExceptionType.cancel) {
      _logger.debug(
        _tag,
        'xx CANCELLED ${err.requestOptions.method} '
        '${err.requestOptions.path} (${elapsedMs}ms)',
      );
      handler.next(err);
      return;
    }

    _logger.error(
      _tag,
      'xx ${err.type.name} ${err.response?.statusCode ?? '-'} '
      '${err.requestOptions.method} ${err.requestOptions.path} (${elapsedMs}ms)',
      error: err.message ?? err.error,
    );

    _analytics.trackEvent(
      'api_error',
      parameters: {
        'method': err.requestOptions.method,
        'path': err.requestOptions.path,
        'status_code': err.response?.statusCode,
        'error_type': err.type.name,
        'duration_ms': elapsedMs,
      },
    );
    handler.next(err);
  }

  int _elapsedMs(RequestOptions options) {
    final start = options.extra[_startTimeKey] as int?;
    if (start == null) return 0;
    return DateTime.now().millisecondsSinceEpoch - start;
  }

  Map<String, Object?>? _summarize(dynamic data) {
    if (data is Map<String, dynamic>) {
      final products = data['products'];
      return {
        'keys': data.keys.toList(),
        if (products is List) 'products_count': products.length,
        if (data.containsKey('total')) 'total': data['total'],
      };
    }
    if (data is List) {
      return {'items_count': data.length};
    }
    return null;
  }
}

