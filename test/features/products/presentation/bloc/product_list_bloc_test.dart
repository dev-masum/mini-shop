import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_shop/core/error/result.dart';
import 'package:mini_shop/core/observability/analytics_tracker.dart';
import 'package:mini_shop/features/products/domain/entities/paginated_products.dart';
import 'package:mini_shop/features/products/domain/entities/product.dart';
import 'package:mini_shop/features/products/domain/usecases/get_categories.dart';
import 'package:mini_shop/features/products/domain/usecases/get_products.dart';
import 'package:mini_shop/features/products/domain/usecases/get_products_by_category.dart';
import 'package:mini_shop/features/products/domain/usecases/search_products.dart';
import 'package:mini_shop/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:mini_shop/features/products/presentation/bloc/product_list_event.dart';
import 'package:mini_shop/features/products/presentation/bloc/product_list_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetProducts extends Mock implements GetProducts {}

class _MockSearchProducts extends Mock implements SearchProducts {}

class _MockGetCategories extends Mock implements GetCategories {}

class _MockGetProductsByCategory extends Mock implements GetProductsByCategory {}

class _MockAnalyticsTracker extends Mock implements AnalyticsTracker {}

void main() {
  late _MockGetProducts getProducts;
  late _MockSearchProducts searchProducts;
  late _MockGetCategories getCategories;
  late _MockGetProductsByCategory getProductsByCategory;
  late _MockAnalyticsTracker analytics;

  const sampleProduct = Product(
    id: 1,
    title: 'Phone',
    description: 'Smartphone',
    category: 'smartphones',
    price: 500,
    discountPercentage: 10,
    rating: 4.5,
    stock: 10,
    thumbnail: 'https://cdn.dummyjson.com/1.png',
  );

  setUp(() {
    getProducts = _MockGetProducts();
    searchProducts = _MockSearchProducts();
    getCategories = _MockGetCategories();
    getProductsByCategory = _MockGetProductsByCategory();
    analytics = _MockAnalyticsTracker();
  });

  blocTest<ProductListBloc, ProductListState>(
    'debounces rapid search queries by 400ms and calls search once',
    build: () {
      when(
        () => searchProducts(
          query: 'phone',
          limit: any(named: 'limit'),
          skip: 0,
        ),
      ).thenAnswer(
        (_) async => const Success(
          PaginatedProducts(
            items: [sampleProduct],
            total: 1,
            skip: 0,
            limit: 10,
          ),
        ),
      );
      return ProductListBloc(
        getProducts,
        searchProducts,
        getCategories,
        getProductsByCategory,
        analytics,
      );
    },
    act: (bloc) async {
      bloc.add(const ProductListEvent.searchQueryChanged('p'));
      bloc.add(const ProductListEvent.searchQueryChanged('ph'));
      bloc.add(const ProductListEvent.searchQueryChanged('phone'));
      await Future<void>.delayed(const Duration(milliseconds: 500));
    },
    verify: (_) {
      verify(
        () => searchProducts(
          query: 'phone',
          limit: any(named: 'limit'),
          skip: 0,
        ),
      ).called(1);
    },
  );
}
