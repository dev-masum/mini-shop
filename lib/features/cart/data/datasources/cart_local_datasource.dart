import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/observability/app_logger.dart';
import '../models/cart_item_model.dart';

abstract interface class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<void> saveCartItems(List<CartItemModel> items);
}

@LazySingleton(as: CartLocalDataSource)
class CartLocalDataSourceImpl implements CartLocalDataSource {
  const CartLocalDataSourceImpl(this._prefs, this._logger);

  final SharedPreferences _prefs;
  final AppLogger _logger;
  static const _tag = 'CART_DS';

  @override
  Future<List<CartItemModel>> getCartItems() async {
    final raw = _prefs.getString(AppConstants.cartStorageKey);
    if (raw == null || raw.isEmpty) {
      return const <CartItemModel>[];
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        throw const FormatException('Stored cart JSON is not a list.');
      }
      return decoded
          .map(
            (entry) => CartItemModel.fromJson(entry as Map<String, dynamic>),
          )
          .toList(growable: false);
    } on FormatException catch (e, st) {
      _logger.warning(
        _tag,
        'Corrupted cart JSON; clearing cache',
        error: e,
        stackTrace: st,
      );
      await _prefs.remove(AppConstants.cartStorageKey);
      throw const CacheException('Saved cart data was corrupted and reset.');
    } on TypeError catch (e, st) {
      _logger.warning(
        _tag,
        'Invalid cart item structure; clearing cache',
        error: e,
        stackTrace: st,
      );
      await _prefs.remove(AppConstants.cartStorageKey);
      throw const CacheException('Saved cart data was corrupted and reset.');
    }
  }

  @override
  Future<void> saveCartItems(List<CartItemModel> items) async {
    try {
      final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
      final ok = await _prefs.setString(AppConstants.cartStorageKey, encoded);
      if (!ok) {
        throw const CacheException('Failed to persist cart items.');
      }
    } catch (e, st) {
      if (e is CacheException) rethrow;
      _logger.error(
        _tag,
        'Error saving cart items',
        error: e,
        stackTrace: st,
      );
      throw const CacheException('Failed to persist cart items.');
    }
  }
}

