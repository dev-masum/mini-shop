import 'package:injectable/injectable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../../../core/observability/analytics_tracker.dart';
import '../../../../core/observability/app_logger.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_datasource.dart';
import '../models/cart_item_model.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  const CartRepositoryImpl(
    this._localDataSource,
    this._logger,
    this._analytics,
  );

  final CartLocalDataSource _localDataSource;
  final AppLogger _logger;
  final AnalyticsTracker _analytics;
  static const _tag = 'CART_REPO';

  @override
  Future<Result<List<CartItem>>> getCartItems() async {
    try {
      final models = await _localDataSource.getCartItems();
      return Success(models.map((m) => m.toEntity()).toList(growable: false));
    } on CacheException catch (e, st) {
      _analytics.trackError(e, st, reason: 'getCartItems_corrupted_reset');
      return const Success(<CartItem>[]);
    } catch (e, st) {
      _logger.error(
        _tag,
        'Unexpected error reading cart',
        error: e,
        stackTrace: st,
      );
      _analytics.trackError(e, st, reason: 'unexpected:getCartItems');
      return const Success(<CartItem>[]);
    }
  }

  @override
  Future<Result<void>> saveCartItems(List<CartItem> items) async {
    try {
      final models = items
          .map(CartItemModel.fromEntity)
          .toList(growable: false);
      await _localDataSource.saveCartItems(models);
      return const Success<void>(null);
    } on CacheException catch (e, st) {
      _analytics.trackError(e, st, reason: 'saveCartItems');
      return FailureResult<void>(Failure.cache(message: e.message));
    } catch (e, st) {
      _logger.error(
        _tag,
        'Unexpected error saving cart',
        error: e,
        stackTrace: st,
      );
      _analytics.trackError(e, st, reason: 'unexpected:saveCartItems');
      return const FailureResult<void>(Failure.unexpected());
    }
  }
}
