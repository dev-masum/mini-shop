import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/observability/analytics_tracker.dart';
import '../../../products/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/usecases/get_cart_items.dart';
import '../../domain/usecases/save_cart_items.dart';
import 'cart_state.dart';

@lazySingleton
class CartCubit extends Cubit<CartState> {
  CartCubit(
    this._getCartItems,
    this._saveCartItems,
    this._analytics,
  ) : super(const CartState());

  final GetCartItems _getCartItems;
  final SaveCartItems _saveCartItems;
  final AnalyticsTracker _analytics;

  Future<void> loadCart() async {
    final result = await _getCartItems();
    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(error: failure, errorVersion: state.errorVersion + 1),
      ),
      onSuccess: (items) => emit(CartState(items: items)),
    );
  }

  /// Adds [product] to the cart. Returns `false` if stock limit is reached.
  bool addToCart(Product product) {
    if (!product.isInStock) return false;

    final existingIndex =
        state.items.indexWhere((item) => item.productId == product.id);
    final updated = List<CartItem>.from(state.items);

    if (existingIndex >= 0) {
      final current = updated[existingIndex];
      if (!current.canIncrement) return false;
      updated[existingIndex] = current.copyWith(quantity: current.quantity + 1);
    } else {
      updated.add(
        CartItem(
          productId: product.id,
          title: product.title,
          thumbnail: product.thumbnail,
          unitPrice: product.discountedPrice,
          originalPrice: product.price,
          stock: product.stock,
          quantity: 1,
        ),
      );
    }

    emit(state.copyWith(items: updated));
    _persist(updated);
    _analytics.trackEvent(
      'add_to_cart',
      parameters: {
        'product_id': product.id,
        'unit_price': product.discountedPrice,
      },
    );
    return true;
  }

  /// Increments item quantity. Returns `false` if stock limit is reached.
  bool incrementQuantity(int productId) {
    final index =
        state.items.indexWhere((item) => item.productId == productId);
    if (index < 0) return false;

    final current = state.items[index];
    if (!current.canIncrement) return false;

    final updated = List<CartItem>.from(state.items);
    updated[index] = current.copyWith(quantity: current.quantity + 1);
    emit(state.copyWith(items: updated));
    _persist(updated);
    return true;
  }

  void decrementQuantity(int productId) {
    final index =
        state.items.indexWhere((item) => item.productId == productId);
    if (index < 0) return;

    final current = state.items[index];
    if (current.quantity <= 1) {
      removeItem(productId);
      return;
    }

    final updated = List<CartItem>.from(state.items);
    updated[index] = current.copyWith(quantity: current.quantity - 1);
    emit(state.copyWith(items: updated));
    _persist(updated);
  }

  void removeItem(int productId) {
    final updated = state.items
        .where((item) => item.productId != productId)
        .toList(growable: false);
    if (updated.length == state.items.length) return;

    emit(state.copyWith(items: updated));
    _persist(updated);
    _analytics.trackEvent(
      'remove_from_cart',
      parameters: {'product_id': productId},
    );
  }

  Future<void> clearCart({bool isOrderPlaced = false}) async {
    final itemCount = state.totalItemCount;
    final total = state.grandTotal;
    emit(state.copyWith(items: const <CartItem>[]));
    await _persist(const <CartItem>[]);
    if (isOrderPlaced) {
      _analytics.trackEvent(
        'place_order',
        parameters: {'item_count': itemCount, 'grand_total': total},
      );
    }
  }

  Future<void> _persist(List<CartItem> items) async {
    final result = await _saveCartItems(items);
    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(error: failure, errorVersion: state.errorVersion + 1),
      ),
      onSuccess: (_) {},
    );
  }
}
