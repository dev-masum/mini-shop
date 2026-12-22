import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';

part 'product_detail_state.freezed.dart';

enum ProductDetailStatus { loading, loaded, failure }

@freezed
abstract class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState({
    required ProductDetailStatus status,
    Product? product,
    Failure? failure,
    @Default(false) bool isRefreshing,
  }) = _ProductDetailState;
}
