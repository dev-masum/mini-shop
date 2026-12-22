import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_product_detail.dart';

part 'product_detail_cubit.freezed.dart';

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

@injectable
class ProductDetailCubit extends Cubit<ProductDetailState> {
  ProductDetailCubit(this._getProductDetail)
      : super(const ProductDetailState(status: ProductDetailStatus.loading));

  final GetProductDetail _getProductDetail;

  Future<void> load(int productId, {Product? initialProduct}) async {
    if (initialProduct != null) {
      emit(
        ProductDetailState(
          status: ProductDetailStatus.loaded,
          product: initialProduct,
          isRefreshing: true,
        ),
      );
    } else {
      emit(const ProductDetailState(status: ProductDetailStatus.loading));
    }

    final result = await _getProductDetail(productId);
    result.fold(
      onFailure: (failure) {
        if (state.product != null) {
          emit(state.copyWith(isRefreshing: false, failure: failure));
        } else {
          emit(
            ProductDetailState(
              status: ProductDetailStatus.failure,
              failure: failure,
            ),
          );
        }
      },
      onSuccess: (product) => emit(
        ProductDetailState(
          status: ProductDetailStatus.loaded,
          product: product,
          isRefreshing: false,
        ),
      ),
    );
  }
}

