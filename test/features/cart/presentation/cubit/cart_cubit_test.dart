import 'package:flutter_test/flutter_test.dart';
import 'package:mini_shop/core/error/result.dart';
import 'package:mini_shop/core/observability/analytics_tracker.dart';
import 'package:mini_shop/features/cart/domain/usecases/get_cart_items.dart';
import 'package:mini_shop/features/cart/domain/usecases/save_cart_items.dart';
import 'package:mini_shop/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:mini_shop/features/products/domain/entities/product.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetCartItems extends Mock implements GetCartItems {}

class _MockSaveCartItems extends Mock implements SaveCartItems {}

class _MockAnalyticsTracker extends Mock implements AnalyticsTracker {}

void main() {
  late _MockGetCartItems getCartItems;
  late _MockSaveCartItems saveCartItems;
  late _MockAnalyticsTracker analytics;
  late CartCubit cubit;

  const sampleProduct = Product(
    id: 10,
    title: 'Wireless Mouse',
    description: 'Ergonomic mouse',
    category: 'electronics',
    price: 50,
    discountPercentage: 10,
    rating: 4.8,
    stock: 2,
    thumbnail: 'https://cdn.dummyjson.com/mouse.png',
  );

  setUp(() {
    getCartItems = _MockGetCartItems();
    saveCartItems = _MockSaveCartItems();
    analytics = _MockAnalyticsTracker();
    when(() => saveCartItems(any())).thenAnswer(
      (_) async => const Success<void>(null),
    );
    cubit = CartCubit(getCartItems, saveCartItems, analytics);
  });

  tearDown(() => cubit.close());

  test('adds product, respects stock cap, decrements to remove, and persists',
      () async {
    expect(cubit.addToCart(sampleProduct), isTrue);
    expect(cubit.state.totalItemCount, 1);
    expect(cubit.state.subtotal, closeTo(45.0, 0.0001));

    expect(cubit.addToCart(sampleProduct), isTrue);
    expect(cubit.state.totalItemCount, 2);

    // Stock limit is 2.
    expect(cubit.addToCart(sampleProduct), isFalse);
    expect(cubit.incrementQuantity(sampleProduct.id), isFalse);

    cubit.decrementQuantity(sampleProduct.id);
    expect(cubit.state.totalItemCount, 1);

    cubit.decrementQuantity(sampleProduct.id);
    expect(cubit.state.isEmpty, isTrue);

    verify(() => saveCartItems(any())).called(4);
  });

  test('clearCart empties items and emits place_order analytics event',
      () async {
    cubit.addToCart(sampleProduct);
    await cubit.clearCart(isOrderPlaced: true);

    expect(cubit.state.isEmpty, isTrue);
    verify(
      () => analytics.trackEvent(
        'place_order',
        parameters: any(named: 'parameters'),
      ),
    ).called(1);
  });
}

