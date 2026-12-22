import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_list_event.freezed.dart';

@freezed
sealed class ProductListEvent with _$ProductListEvent {
  const factory ProductListEvent.started() = ProductListStarted;
  const factory ProductListEvent.loadMore() = ProductListLoadMore;
  const factory ProductListEvent.refreshed() = ProductListRefreshed;
  const factory ProductListEvent.searchQueryChanged(String query) =
      ProductListSearchQueryChanged;
  const factory ProductListEvent.categorySelected(String? slug) =
      ProductListCategorySelected;
  const factory ProductListEvent.retried() = ProductListRetried;
}

