import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_shop/core/error/failures.dart';
import 'package:mini_shop/core/error/result.dart';
import 'package:mini_shop/core/observability/analytics_tracker.dart';
import 'package:mini_shop/features/products/domain/entities/category.dart';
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

  const p1 = Product(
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

  const p2 = Product(
    id: 2,
    title: 'Laptop',
    description: 'Notebook',
    category: 'laptops',
    price: 1000,
    discountPercentage: 5,
    rating: 4.7,
    stock: 5,
    thumbnail: 'https://cdn.dummyjson.com/2.png',
  );

  setUp(() {
    getProducts = _MockGetProducts();
    searchProducts = _MockSearchProducts();
    getCategories = _MockGetCategories();
    getProductsByCategory = _MockGetProductsByCategory();
    analytics = _MockAnalyticsTracker();
  });

  ProductListBloc buildBloc() => ProductListBloc(
        getProducts,
        searchProducts,
        getCategories,
        getProductsByCategory,
        analytics,
      );

  blocTest<ProductListBloc, ProductListState>(
    'loads initial products and categories on started',
    build: () {
      when(() => getProducts(limit: any(named: 'limit'), skip: 0)).thenAnswer(
        (_) async => const Success(
          PaginatedProducts(items: [p1], total: 2, skip: 0, limit: 10),
        ),
      );
      when(() => getCategories()).thenAnswer(
        (_) async => const Success([Category(slug: 'laptops', name: 'Laptops')]),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const ProductListEvent.started()),
    expect: () => [
      const ProductListState(status: ProductListStatus.loading),
      const ProductListState(
        status: ProductListStatus.loaded,
        products: [p1],
        categories: [Category(slug: 'laptops', name: 'Laptops')],
        skip: 1,
        total: 2,
        hasReachedMax: false,
      ),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'emits NetworkFailure when offline on initial load',
    build: () {
      when(() => getProducts(limit: any(named: 'limit'), skip: 0)).thenAnswer(
        (_) async => const FailureResult(Failure.network()),
      );
      when(() => getCategories()).thenAnswer(
        (_) async => const FailureResult(Failure.network()),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const ProductListEvent.started()),
    expect: () => [
      const ProductListState(status: ProductListStatus.loading),
      const ProductListState(
        status: ProductListStatus.failure,
        failure: Failure.network(),
      ),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'appends next page on loadMore',
    seed: () => const ProductListState(
      status: ProductListStatus.loaded,
      products: [p1],
      skip: 1,
      total: 2,
      hasReachedMax: false,
    ),
    build: () {
      when(() => getProducts(limit: any(named: 'limit'), skip: 1)).thenAnswer(
        (_) async => const Success(
          PaginatedProducts(items: [p2], total: 2, skip: 1, limit: 10),
        ),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const ProductListEvent.loadMore()),
    expect: () => [
      const ProductListState(
        status: ProductListStatus.loaded,
        products: [p1],
        skip: 1,
        total: 2,
        hasReachedMax: false,
        isLoadingMore: true,
      ),
      const ProductListState(
        status: ProductListStatus.loaded,
        products: [p1, p2],
        skip: 2,
        total: 2,
        hasReachedMax: true,
        isLoadingMore: false,
      ),
    ],
  );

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
          PaginatedProducts(items: [p1], total: 1, skip: 0, limit: 10),
        ),
      );
      return buildBloc();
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

