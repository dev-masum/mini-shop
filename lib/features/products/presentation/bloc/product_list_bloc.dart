import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:stream_transform/stream_transform.dart';

import '../../../../core/error/result.dart';
import '../../../../core/observability/analytics_tracker.dart';
import '../../domain/entities/paginated_products.dart';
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
    this._getProductsByCategory,
    this._analytics,
  ) : super(const ProductListInitial()) {
    on<ProductListStarted>(_onStarted);
    on<ProductListLoadMore>(_onLoadMore, transformer: droppable());
    on<ProductListRefreshed>(_onRefreshed);
    on<ProductListSearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: _debounceRestartable(const Duration(milliseconds: 400)),
    );
    on<ProductListCategorySelected>(
      _onCategorySelected,
      transformer: restartable(),
    );
    on<ProductListRetried>(_onRetried);
  }

  final GetProducts _getProducts;
  final SearchProducts _searchProducts;
  final GetProductsByCategory _getProductsByCategory;
  final AnalyticsTracker _analytics;

  String _activeQuery = '';
  String? _activeCategorySlug;
  int _total = 0;

  bool _hasReachedMax(List<dynamic> products) => products.length >= _total;

  Future<void> _onStarted(
    ProductListStarted event,
    Emitter<ProductListState> emit,
  ) async {
    _activeQuery = '';
    _activeCategorySlug = null;
    await _loadFirstPage(emit);
  }

  Future<void> _onLoadMore(
    ProductListLoadMore event,
    Emitter<ProductListState> emit,
  ) async {
    final current = state;
    if (current is! ProductListLoaded ||
        current.isLoadingMore ||
        _hasReachedMax(current.products)) {
      return;
    }

    emit(current.copyWith(isLoadingMore: true, loadMoreFailure: null));

    final result = await _fetchPage(skip: current.products.length);
    result.fold(
      onFailure: (failure) => emit(
        current.copyWith(isLoadingMore: false, loadMoreFailure: failure),
      ),
      onSuccess: (page) {
        _total = page.total;
        final merged = [...current.products, ...page.items];
        emit(ProductListLoaded(products: merged));
      },
    );
  }

  Future<void> _onRefreshed(
    ProductListRefreshed event,
    Emitter<ProductListState> emit,
  ) async {
    final current = state;
    if (current is ProductListLoaded) {
      emit(current.copyWith(isRefreshing: true, refreshFailure: null));
    } else if (current is ProductListEmpty) {
      emit(current.copyWith(isRefreshing: true));
    }

    final result = await _fetchPage(skip: 0);
    result.fold(
      onFailure: (failure) {
        if (current is ProductListLoaded) {
          emit(
            current.copyWith(
              isRefreshing: false,
              refreshFailure: failure,
              refreshErrorVersion: current.refreshErrorVersion + 1,
            ),
          );
        } else {
          emit(ProductListFailure(failure));
        }
      },
      onSuccess: (page) => _emitFirstPage(page, emit),
    );
  }

  Future<void> _onSearchQueryChanged(
    ProductListSearchQueryChanged event,
    Emitter<ProductListState> emit,
  ) async {
    final trimmed = event.query.trim();
    if (trimmed == _activeQuery && state is! ProductListInitial) {
      return;
    }

    _activeQuery = trimmed;
    if (trimmed.isNotEmpty) {
      // Search and category endpoints are separate on DummyJSON.
      _activeCategorySlug = null;
      _analytics.trackEvent('search_performed', parameters: {'query': trimmed});
    }

    await _loadFirstPage(emit);
  }

  Future<void> _onCategorySelected(
    ProductListCategorySelected event,
    Emitter<ProductListState> emit,
  ) async {
    if (event.slug == _activeCategorySlug && _activeQuery.isEmpty) {
      return;
    }

    _activeCategorySlug = event.slug;
    _activeQuery = '';
    _analytics.trackEvent(
      'category_selected',
      parameters: {'slug': event.slug ?? 'all'},
    );

    await _loadFirstPage(emit);
  }

  Future<void> _onRetried(
    ProductListRetried event,
    Emitter<ProductListState> emit,
  ) =>
      _loadFirstPage(emit);

  Future<void> _loadFirstPage(Emitter<ProductListState> emit) async {
    emit(const ProductListLoading());
    final result = await _fetchPage(skip: 0);
    result.fold(
      onFailure: (failure) => emit(ProductListFailure(failure)),
      onSuccess: (page) => _emitFirstPage(page, emit),
    );
  }

  void _emitFirstPage(
    PaginatedProducts page,
    Emitter<ProductListState> emit,
  ) {
    _total = page.total;
    if (page.items.isEmpty) {
      emit(ProductListEmpty(searchQuery: _activeQuery));
      return;
    }
    emit(ProductListLoaded(products: page.items));
  }

  Future<Result<PaginatedProducts>> _fetchPage({required int skip}) {
    if (_activeQuery.isNotEmpty) {
      return _searchProducts(
        query: _activeQuery,
        limit: 10,
        skip: skip,
      );
    }
    if (_activeCategorySlug != null) {
      return _getProductsByCategory(
        slug: _activeCategorySlug!,
        limit: 10,
        skip: skip,
      );
    }
    return _getProducts(limit: 10, skip: skip);
  }
}
