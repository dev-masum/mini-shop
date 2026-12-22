import 'package:dio/dio.dart';

import '../error/exceptions.dart';

extension DioExceptionX on DioException {
  /// Maps a [DioException] into a Data-layer [AppException].
  AppException toAppException() {
    switch (type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(
          'Unable to reach the server. Please check your internet connection.',
        );
      case DioExceptionType.badResponse:
        final statusCode = response?.statusCode;
        final data = response?.data;
        final serverMessage =
            data is Map<String, dynamic> ? data['message'] as String? : null;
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
