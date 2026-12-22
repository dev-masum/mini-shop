import 'package:injectable/injectable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../../../core/observability/analytics_tracker.dart';
import '../../../../core/observability/app_logger.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/paginated_products.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(
    this._remoteDataSource,
    this._logger,
    this._analytics,
  );

  final ProductRemoteDataSource _remoteDataSource;
  final AppLogger _logger;
  final AnalyticsTracker _analytics;
  static const _tag = 'PRODUCT_REPO';

  @override
  Future<Result<PaginatedProducts>> getProducts({
    required int limit,
    required int skip,
  }) =>
      _guard('getProducts', () async {
        final model = await _remoteDataSource.getProducts(
          limit: limit,
          skip: skip,
        );
        return model.toEntity();
      });

  @override
  Future<Result<PaginatedProducts>> searchProducts({
    required String query,
    required int limit,
    required int skip,
  }) =>
      _guard('searchProducts', () async {
        final model = await _remoteDataSource.searchProducts(
          query: query,
          limit: limit,
          skip: skip,
        );
        return model.toEntity();
      });

  @override
  Future<Result<List<Category>>> getCategories() =>
      _guard('getCategories', () async {
        final models = await _remoteDataSource.getCategories();
        return models.map((m) => m.toEntity()).toList(growable: false);
      });

  @override
  Future<Result<PaginatedProducts>> getProductsByCategory({
    required String slug,
    required int limit,
    required int skip,
  }) =>
      _guard('getProductsByCategory', () async {
        final model = await _remoteDataSource.getProductsByCategory(
          slug: slug,
          limit: limit,
          skip: skip,
        );
        return model.toEntity();
      });

  @override
  Future<Result<Product>> getProductDetail(int id) =>
      _guard('getProductDetail', () async {
        final model = await _remoteDataSource.getProductDetail(id);
        return model.toEntity();
      });

  Future<Result<T>> _guard<T>(
    String operation,
    Future<T> Function() action,
  ) async {
    try {
      final data = await action();
      return Success<T>(data);
    } on NetworkException catch (e, st) {
      _analytics.trackError(e, st, reason: operation);
      return FailureResult<T>(Failure.network(message: e.message));
    } on ServerException catch (e, st) {
      _analytics.trackError(e, st, reason: operation);
      return FailureResult<T>(
        Failure.server(message: e.message, statusCode: e.statusCode),
      );
    } on CacheException catch (e, st) {
      _logger.warning(_tag, 'Cache error in $operation', error: e, stackTrace: st);
      _analytics.trackError(e, st, reason: operation);
      return FailureResult<T>(Failure.cache(message: e.message));
    } catch (e, st) {
      _logger.error(_tag, 'Unexpected error in $operation', error: e, stackTrace: st);
      _analytics.trackError(e, st, reason: 'unexpected:$operation');
      return FailureResult<T>(const Failure.unexpected());
    }
  }
}

