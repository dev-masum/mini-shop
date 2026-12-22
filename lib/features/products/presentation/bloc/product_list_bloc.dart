import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:stream_transform/stream_transform.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/result.dart';
import '../../../../core/observability/analytics_tracker.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/paginated_products.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_products_by_category.dart';
import '../../domain/usecases/search_products.dart';
import 'product_list_event.dart';
import 'product_list_state.dart';

EventTransformer<E> _debounceRestartable<E>(Duration duration) {
  return (events, mapper) {
    return restartable<E>()(events.debounce(duration), mapper);
  };
}

@injectable
class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  ProductListBloc(
    this._getProducts,
    this._searchProducts,
    this._getCategories,
    this._getProductsByCategory,
    this._analytics,
  ) : super(const ProductListState()) {
    on<ProductListStarted>(_onStarted);
    on<ProductListLoadMore>(_onLoadMore, transformer: droppable());
    on<ProductListRefreshed>(_onRefreshed);
    on<ProductListSearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: _debounceRestartable(ApiConstants.searchDebounce),
    );
    on<ProductListCategorySelected>(_onCategorySelected, transformer: restartable());
    on<ProductListRetried>(_onRetried);
  }

  final GetProducts _getProducts;
  final SearchProducts _searchProducts;
  final GetCategories _getCategories;
  final GetProductsByCategory _getProductsByCategory;
  final AnalyticsTracker _analytics;

  Future<void> _onStarted(
    ProductListStarted event,
    Emitter<ProductListState> emit,
  ) async {
    emit(state.copyWith(status: ProductListStatus.loading, failure: null));

    final results = await Future.wait([
      _getProducts(limit: ApiConstants.pageSize, skip: 0),
      _getCategories(),
    ]);

    final productsResult = results[0] as Result<PaginatedProducts>;
    final categoriesResult = results[1] as Result<List<Category>>;

    final categories = categoriesResult.fold(
      onFailure: (_) => state.categories,
      onSuccess: (list) => list,
    );

    productsResult.fold(
      onFailure: (failure) => emit(
        state.copyWith(
          status: ProductListStatus.failure,
          categories: categories,
          failure: failure,
        ),
      ),
      onSuccess: (page) => emit(
        state.copyWith(
          status: page.items.isEmpty
              ? ProductListStatus.empty
              : ProductListStatus.loaded,
          products: page.items,
          categories: categories,
          skip: page.items.length,
          total: page.total,
          hasReachedMax: !page.hasMore,
          failure: null,
          loadMoreFailure: null,
        ),
      ),
    );
  }

  Future<void> _onLoadMore(
    ProductListLoadMore event,
    Emitter<ProductListState> emit,
  ) async {
    if (state.isLoadingMore ||
        state.hasReachedMax ||
        state.status != ProductListStatus.loaded) {
      return;
    }

    emit(state.copyWith(isLoadingMore: true, loadMoreFailure: null));

    final result = await _fetchPage(
      query: state.searchQuery,
      categorySlug: state.selectedCategorySlug,
      skip: state.skip,
    );

    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(
          isLoadingMore: false,
          loadMoreFailure: failure,
        ),
      ),
      onSuccess: (page) {
        final merged = [...state.products, ...page.items];
        emit(
          state.copyWith(
            isLoadingMore: false,
            products: merged,
            skip: merged.length,
            total: page.total,
            hasReachedMax: !page.hasMore || page.items.isEmpty,
            loadMoreFailure: null,
          ),
        );
      },
    );
  }

  Future<void> _onRefreshed(
    ProductListRefreshed event,
    Emitter<ProductListState> emit,
  ) async {
    final result = await _fetchPage(
      query: state.searchQuery,
      categorySlug: state.selectedCategorySlug,
      skip: 0,
    );

    var categories = state.categories;
    if (categories.isEmpty) {
      final catResult = await _getCategories();
      categories = catResult.fold(
        onFailure: (_) => categories,
        onSuccess: (list) => list,
      );
    }

    result.fold(
      onFailure: (failure) {
        if (state.products.isNotEmpty) {
          emit(
            state.copyWith(
              categories: categories,
              refreshFailure: failure,
              refreshErrorVersion: state.refreshErrorVersion + 1,
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: ProductListStatus.failure,
              categories: categories,
              failure: failure,
            ),
          );
        }
      },
      onSuccess: (page) => emit(
        state.copyWith(
          status: page.items.isEmpty
              ? ProductListStatus.empty
              : ProductListStatus.loaded,
          products: page.items,
          categories: categories,
          skip: page.items.length,
          total: page.total,
          hasReachedMax: !page.hasMore,
          failure: null,
          loadMoreFailure: null,
          refreshFailure: null,
        ),
      ),
    );
  }

  Future<void> _onSearchQueryChanged(
    ProductListSearchQueryChanged event,
    Emitter<ProductListState> emit,
  ) async {
    final trimmed = event.query.trim();
    if (trimmed == state.searchQuery &&
        state.status != ProductListStatus.initial) {
      return;
    }

    // Search and category endpoints are separate on DummyJSON,
    // so searching resets the category filter back to "All".
    emit(
      state.copyWith(
        status: ProductListStatus.loading,
        searchQuery: trimmed,
        selectedCategorySlug:
            trimmed.isNotEmpty ? null : state.selectedCategorySlug,
        products: const [],
        skip: 0,
        total: 0,
        hasReachedMax: false,
        failure: null,
        loadMoreFailure: null,
      ),
    );

    if (trimmed.isNotEmpty) {
      _analytics.trackEvent('search_performed', parameters: {'query': trimmed});
    }

    final result = await _fetchPage(
      query: trimmed,
      categorySlug: trimmed.isNotEmpty ? null : state.selectedCategorySlug,
      skip: 0,
    );

    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(
          status: ProductListStatus.failure,
          failure: failure,
        ),
      ),
      onSuccess: (page) => emit(
        state.copyWith(
          status: page.items.isEmpty
              ? ProductListStatus.empty
              : ProductListStatus.loaded,
          products: page.items,
          skip: page.items.length,
          total: page.total,
          hasReachedMax: !page.hasMore,
          failure: null,
        ),
      ),
    );
  }

  Future<void> _onCategorySelected(
    ProductListCategorySelected event,
    Emitter<ProductListState> emit,
  ) async {
    if (event.slug == state.selectedCategorySlug && state.searchQuery.isEmpty) {
      return;
    }

    _analytics.trackEvent(
      'category_selected',
      parameters: {'slug': event.slug ?? 'all'},
    );

    emit(
      state.copyWith(
        status: ProductListStatus.loading,
        selectedCategorySlug: event.slug,
        searchQuery: '',
        products: const [],
        skip: 0,
        total: 0,
        hasReachedMax: false,
        failure: null,
        loadMoreFailure: null,
      ),
    );

    final result = await _fetchPage(
      query: '',
      categorySlug: event.slug,
      skip: 0,
    );

    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(
          status: ProductListStatus.failure,
          failure: failure,
        ),
      ),
      onSuccess: (page) => emit(
        state.copyWith(
          status: page.items.isEmpty
              ? ProductListStatus.empty
              : ProductListStatus.loaded,
          products: page.items,
          skip: page.items.length,
          total: page.total,
          hasReachedMax: !page.hasMore,
          failure: null,
        ),
      ),
    );
  }

  Future<void> _onRetried(
    ProductListRetried event,
    Emitter<ProductListState> emit,
  ) async {
    if (state.categories.isEmpty &&
        state.searchQuery.isEmpty &&
        state.selectedCategorySlug == null) {
      await _onStarted(const ProductListStarted(), emit);
      return;
    }

    emit(state.copyWith(status: ProductListStatus.loading, failure: null));
    final result = await _fetchPage(
      query: state.searchQuery,
      categorySlug: state.selectedCategorySlug,
      skip: 0,
    );

    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(
          status: ProductListStatus.failure,
          failure: failure,
        ),
      ),
      onSuccess: (page) => emit(
        state.copyWith(
          status: page.items.isEmpty
              ? ProductListStatus.empty
              : ProductListStatus.loaded,
          products: page.items,
          skip: page.items.length,
          total: page.total,
          hasReachedMax: !page.hasMore,
          failure: null,
        ),
      ),
    );
  }

  Future<Result<PaginatedProducts>> _fetchPage({
    required String query,
    required String? categorySlug,
    required int skip,
  }) {
    if (query.isNotEmpty) {
      return _searchProducts(
        query: query,
        limit: ApiConstants.pageSize,
        skip: skip,
      );
    }
    if (categorySlug != null) {
      return _getProductsByCategory(
        slug: categorySlug,
        limit: ApiConstants.pageSize,
        skip: skip,
      );
    }
    return _getProducts(limit: ApiConstants.pageSize, skip: skip);
  }
}
