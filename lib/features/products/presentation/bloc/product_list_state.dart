import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';

part 'product_list_state.freezed.dart';

enum ProductListStatus { initial, loading, loaded, empty, failure }

@freezed
abstract class ProductListState with _$ProductListState {
  const factory ProductListState({
    @Default(ProductListStatus.initial) ProductListStatus status,
    @Default(<Product>[]) List<Product> products,
    @Default(<Category>[]) List<Category> categories,
    String? selectedCategorySlug,
    @Default('') String searchQuery,
    @Default(0) int skip,
    @Default(0) int total,
    @Default(false) bool hasReachedMax,
    @Default(false) bool isLoadingMore,
    Failure? failure,
    Failure? loadMoreFailure,
    Failure? refreshFailure,
    @Default(0) int refreshErrorVersion,
  }) = _ProductListState;
}

