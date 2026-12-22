import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item.freezed.dart';

@freezed
abstract class CartItem with _$CartItem {
  const CartItem._();

  const factory CartItem({
    required int productId,
    required String title,
    required String thumbnail,
    required double unitPrice,
    required double originalPrice,
    required int stock,
    required int quantity,
  }) = _CartItem;

  double get lineTotal => unitPrice * quantity;
  bool get canIncrement => quantity < stock;
}

