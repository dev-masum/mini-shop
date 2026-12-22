// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:go_router/go_router.dart' as _i583;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/cart/data/datasources/cart_local_datasource.dart'
    as _i339;
import '../../features/cart/data/repositories/cart_repository_impl.dart'
    as _i642;
import '../../features/cart/domain/repositories/cart_repository.dart' as _i322;
import '../../features/cart/domain/usecases/get_cart_items.dart' as _i400;
import '../../features/cart/domain/usecases/save_cart_items.dart' as _i458;
import '../../features/cart/presentation/cubit/cart_cubit.dart' as _i499;
import '../../features/products/data/datasources/product_api_client.dart'
    as _i347;
import '../../features/products/data/datasources/product_remote_datasource.dart'
    as _i333;
import '../../features/products/data/repositories/product_repository_impl.dart'
    as _i764;
import '../../features/products/domain/repositories/product_repository.dart'
    as _i963;
import '../../features/products/domain/usecases/get_categories.dart' as _i2;
import '../../features/products/domain/usecases/get_product_detail.dart'
    as _i892;
import '../../features/products/domain/usecases/get_products.dart' as _i143;
import '../../features/products/domain/usecases/get_products_by_category.dart'
    as _i694;
import '../../features/products/domain/usecases/search_products.dart' as _i256;
import '../../features/products/presentation/bloc/product_detail_cubit.dart'
    as _i943;
import '../../features/products/presentation/bloc/product_list_bloc.dart'
    as _i848;
import '../../features/products/presentation/cubit/category_cubit.dart'
    as _i449;
import '../network/api_error_handler.dart' as _i246;
import '../network/network_info.dart' as _i932;
import '../observability/analytics_tracker.dart' as _i926;
import '../observability/app_bloc_observer.dart' as _i948;
import '../observability/app_logger.dart' as _i874;
import '../observability/app_route_observer.dart' as _i115;
import '../theme/theme_cubit.dart' as _i611;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i895.Connectivity>(() => registerModule.connectivity);
    gh.lazySingleton<_i874.AppLogger>(() => const _i874.ConsoleAppLogger());
    gh.lazySingleton<_i932.NetworkInfo>(
      () => _i932.NetworkInfoImpl(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i339.CartLocalDataSource>(
      () => _i339.CartLocalDataSourceImpl(
        gh<_i460.SharedPreferences>(),
        gh<_i874.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i926.AnalyticsTracker>(
      () => _i926.ConsoleAnalyticsTracker(gh<_i874.AppLogger>()),
    );
    gh.lazySingleton<_i246.ApiErrorHandler>(
      () => _i246.ApiErrorHandler(gh<_i874.AppLogger>()),
    );
    gh.lazySingleton<_i322.CartRepository>(
      () => _i642.CartRepositoryImpl(
        gh<_i339.CartLocalDataSource>(),
        gh<_i874.AppLogger>(),
        gh<_i926.AnalyticsTracker>(),
      ),
    );
    gh.lazySingleton<_i611.ThemeCubit>(
      () => _i611.ThemeCubit(
        gh<_i460.SharedPreferences>(),
        gh<_i874.AppLogger>(),
        gh<_i926.AnalyticsTracker>(),
      ),
    );
    gh.lazySingleton<_i948.AppBlocObserver>(
      () => _i948.AppBlocObserver(
        gh<_i874.AppLogger>(),
        gh<_i926.AnalyticsTracker>(),
      ),
    );
    gh.lazySingleton<_i115.AppRouteObserver>(
      () => _i115.AppRouteObserver(
        gh<_i874.AppLogger>(),
        gh<_i926.AnalyticsTracker>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i932.NetworkInfo>(),
        gh<_i874.AppLogger>(),
        gh<_i926.AnalyticsTracker>(),
      ),
    );
    gh.lazySingleton<_i400.GetCartItems>(
      () => _i400.GetCartItems(gh<_i322.CartRepository>()),
    );
    gh.lazySingleton<_i458.SaveCartItems>(
      () => _i458.SaveCartItems(gh<_i322.CartRepository>()),
    );
    gh.lazySingleton<_i347.ProductApiClient>(
      () => registerModule.productApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i333.ProductRemoteDataSource>(
      () => _i333.ProductRemoteDataSourceImpl(
        gh<_i347.ProductApiClient>(),
        gh<_i246.ApiErrorHandler>(),
      ),
    );
    gh.lazySingleton<_i583.GoRouter>(
      () => registerModule.router(gh<_i115.AppRouteObserver>()),
    );
    gh.lazySingleton<_i499.CartCubit>(
      () => _i499.CartCubit(
        gh<_i400.GetCartItems>(),
        gh<_i458.SaveCartItems>(),
        gh<_i926.AnalyticsTracker>(),
      ),
    );
    gh.lazySingleton<_i963.ProductRepository>(
      () => _i764.ProductRepositoryImpl(
        gh<_i333.ProductRemoteDataSource>(),
        gh<_i874.AppLogger>(),
        gh<_i926.AnalyticsTracker>(),
      ),
    );
    gh.lazySingleton<_i2.GetCategories>(
      () => _i2.GetCategories(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i892.GetProductDetail>(
      () => _i892.GetProductDetail(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i143.GetProducts>(
      () => _i143.GetProducts(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i694.GetProductsByCategory>(
      () => _i694.GetProductsByCategory(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i256.SearchProducts>(
      () => _i256.SearchProducts(gh<_i963.ProductRepository>()),
    );
    gh.factory<_i449.CategoryCubit>(
      () => _i449.CategoryCubit(gh<_i2.GetCategories>()),
    );
    gh.factory<_i848.ProductListBloc>(
      () => _i848.ProductListBloc(
        gh<_i143.GetProducts>(),
        gh<_i256.SearchProducts>(),
        gh<_i694.GetProductsByCategory>(),
        gh<_i926.AnalyticsTracker>(),
      ),
    );
    gh.factory<_i943.ProductDetailCubit>(
      () => _i943.ProductDetailCubit(gh<_i892.GetProductDetail>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
