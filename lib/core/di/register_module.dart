import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/products/data/datasources/product_api_client.dart';
import '../network/connectivity_interceptor.dart';
import '../network/network_info.dart';
import '../observability/analytics_tracker.dart';
import '../observability/app_dio_interceptor.dart';
import '../observability/app_logger.dart';
import '../observability/app_route_observer.dart';
import '../router/app_router.dart';

@module
abstract class RegisterModule {
  @preResolve
  @lazySingleton
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  Connectivity get connectivity => Connectivity();

  @lazySingleton
  Dio dio(
    NetworkInfo networkInfo,
    AppLogger logger,
    AnalyticsTracker analytics,
  ) {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://dummyjson.com',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        headers: const {'Accept': 'application/json'},
      ),
    );
    dio.interceptors.addAll([
      ConnectivityInterceptor(networkInfo),
      AppDioInterceptor(logger, analytics),
    ]);
    return dio;
  }

  @lazySingleton
  ProductApiClient productApiClient(Dio dio) => ProductApiClient(dio);

  @lazySingleton
  GoRouter router(AppRouteObserver routeObserver) =>
      createAppRouter(routeObserver: routeObserver);
}
