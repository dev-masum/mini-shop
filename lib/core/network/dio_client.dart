import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../error/exceptions.dart';
import 'network_info.dart';

/// Thin wrapper over the live DummyJSON [Dio] instance.
/// Throws typed [AppException]s; never swallows errors silently.
@lazySingleton
class DioClient {
  const DioClient(this._dio, this._networkInfo);

  final Dio _dio;
  final NetworkInfo _networkInfo;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    final connected = await _networkInfo.isConnected;
    if (!connected) {
      throw const NetworkException();
    }

    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw mapDioException(e);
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

