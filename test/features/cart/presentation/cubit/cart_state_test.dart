import 'package:flutter_test/flutter_test.dart';
import 'package:mini_shop/core/constants/app_constants.dart';
import 'package:mini_shop/features/cart/domain/entities/cart_item.dart';
import 'package:mini_shop/features/cart/presentation/cubit/cart_cubit.dart';

void main() {
  group('CartState totals', () {
    test('empty cart has zero subtotal, delivery charge, and grand total', () {
      const state = CartState();

      expect(state.isEmpty, isTrue);
      expect(state.totalItemCount, 0);
      expect(state.subtotal, 0.0);
      expect(state.deliveryCharge, 0.0);
      expect(state.grandTotal, 0.0);
    });

    test('calculates line totals, subtotal, fixed \$5 delivery, and grand total',
        () {
      const state = CartState(
        items: [
          CartItem(
            productId: 1,
            title: 'Item A',
            thumbnail: 'a.png',
            unitPrice: 12.50,
            originalPrice: 15.00,
            stock: 5,
            quantity: 2,
          ),
          CartItem(
            productId: 2,
            title: 'Item B',
            thumbnail: 'b.png',
            unitPrice: 7.25,
            originalPrice: 7.25,
            stock: 3,
            quantity: 1,
          ),
        ],
      );

      expect(state.isEmpty, isFalse);
      expect(state.totalItemCount, 3);
      expect(state.subtotal, closeTo(32.25, 0.0001));
      expect(state.deliveryCharge, AppConstants.deliveryCharge);
      expect(state.grandTotal, closeTo(37.25, 0.0001));
    });
  });
}

