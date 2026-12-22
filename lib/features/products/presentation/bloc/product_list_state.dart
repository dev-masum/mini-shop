import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';

part 'product_list_state.freezed.dart';

@freezed
sealed class ProductListState with _$ProductListState {
  const factory ProductListState.initial() = ProductListInitial;

  const factory ProductListState.loading() = ProductListLoading;

  const factory ProductListState.empty({
    @Default('') String searchQuery,
    @Default(false) bool isRefreshing,
  }) = ProductListEmpty;

  const factory ProductListState.failure(Failure failure) = ProductListFailure;

  const factory ProductListState.loaded({
    required List<Product> products,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isRefreshing,
    Failure? loadMoreFailure,
    Failure? refreshFailure,
    @Default(0) int refreshErrorVersion,
  }) = ProductListLoaded;
}
