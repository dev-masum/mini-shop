import 'package:dio/dio.dart';

import 'network_info.dart';

/// Fast-fails outgoing Dio requests when the device reports no network
/// interface, rejecting with [DioExceptionType.connectionError] so
/// [AppDioInterceptor] and exception mapping handle it uniformly.
class ConnectivityInterceptor extends Interceptor {
  ConnectivityInterceptor(this._networkInfo);

  final NetworkInfo _networkInfo;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final connected = await _networkInfo.isConnected;
    if (!connected) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          message: 'No internet connection. Please check your network.',
        ),
        true,
      );
      return;
    }
    handler.next(options);
  }
}
