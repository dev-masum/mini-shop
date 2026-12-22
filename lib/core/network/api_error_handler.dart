import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../error/exceptions.dart';
import '../extensions/dio_exception_extension.dart';
import '../observability/app_logger.dart';

/// Centralized error-mapping helper for Retrofit/Dio API calls.
/// Translates [DioException], [FormatException], and [TypeError] into typed
/// Data-layer [AppException]s.
@lazySingleton
class ApiErrorHandler {
  const ApiErrorHandler(this._logger);

  final AppLogger _logger;
  static const _tag = 'NETWORK';

  Future<T> guard<T>(
    String operation,
    Future<T> Function() call,
  ) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw e.toAppException();
    } on FormatException catch (e, st) {
      _logger.error(
        _tag,
        'Failed to parse response for $operation',
        error: e,
        stackTrace: st,
      );
      throw const ServerException('Invalid response format from server.');
    } on TypeError catch (e, st) {
      _logger.error(
        _tag,
        'Type mismatch while parsing response for $operation',
        error: e,
        stackTrace: st,
      );
      throw const ServerException('Invalid response format from server.');
    }
  }
}
