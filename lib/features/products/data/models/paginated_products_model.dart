import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/paginated_products.dart';
import 'product_model.dart';

part 'paginated_products_model.freezed.dart';
part 'paginated_products_model.g.dart';

@freezed
abstract class PaginatedProductsModel with _$PaginatedProductsModel {
  const PaginatedProductsModel._();

  const factory PaginatedProductsModel({
    @Default(<ProductModel>[]) List<ProductModel> products,
    @Default(0) int total,
    @Default(0) int skip,
    @Default(10) int limit,
  }) = _PaginatedProductsModel;

  factory PaginatedProductsModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedProductsModelFromJson(json);

  PaginatedProducts toEntity() => PaginatedProducts(
        items: products.map((m) => m.toEntity()).toList(growable: false),
        total: total,
        skip: skip,
        limit: limit,
      );
}

