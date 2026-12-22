import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/cart_item.dart';

part 'cart_item_model.freezed.dart';
part 'cart_item_model.g.dart';

@freezed
abstract class CartItemModel with _$CartItemModel {
  const CartItemModel._();

  const factory CartItemModel({
    required int productId,
    required String title,
    required String thumbnail,
    required double unitPrice,
    required double originalPrice,
    required int stock,
    required int quantity,
  }) = _CartItemModel;

  factory CartItemModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemModelFromJson(json);

  factory CartItemModel.fromEntity(CartItem item) => CartItemModel(
        productId: item.productId,
        title: item.title,
        thumbnail: item.thumbnail,
        unitPrice: item.unitPrice,
        originalPrice: item.originalPrice,
        stock: item.stock,
        quantity: item.quantity,
      );

  CartItem toEntity() => CartItem(
        productId: productId,
        title: title,
        thumbnail: thumbnail,
        unitPrice: unitPrice,
        originalPrice: originalPrice,
        stock: stock,
        quantity: quantity,
      );
}

