import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../error/exceptions.dart';
import '../observability/app_logger.dart';

/// Centralized error-mapping helper for Retrofit/Dio API calls.
/// Translates [DioException], [FormatException], and [TypeError] into typed
/// Data-layer [AppException]s.
@lazySingleton
class DioClient {
  const DioClient(this._logger);

  final AppLogger _logger;
  static const _tag = 'NETWORK';

  Future<T> guard<T>(
    String operation,
    Future<T> Function() call,
  ) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw mapDioException(e);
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

  /// Maps a [DioException] into a Data-layer [AppException].
  AppException mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(
          'Unable to reach the server. Please check your internet connection.',
        );
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final data = e.response?.data;
        final serverMessage = data is Map<String, dynamic>
            ? data['message'] as String?
            : null;
        return ServerException(
          serverMessage ?? _defaultStatusMessage(statusCode),
          statusCode: statusCode,
        );
      case DioExceptionType.cancel:
        return const ServerException('Request was cancelled.');
      case DioExceptionType.badCertificate:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.unknown:
        return const ServerException(
          'Unexpected network error. Please try again.',
        );
    }
  }

  String _defaultStatusMessage(int? statusCode) {
    return switch (statusCode) {
      400 => 'Invalid request. Please try again.',
      404 => 'The requested item was not found.',
      final int code when code >= 500 && code < 600 =>
        'Server is temporarily unavailable. Please retry.',
      _ => 'Request failed. Please try again.',
    };
  }
}
