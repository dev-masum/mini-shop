import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/cart_item.dart';

part 'cart_state.freezed.dart';

@freezed
abstract class CartState with _$CartState {
  const CartState._();

  const factory CartState({
    @Default(<CartItem>[]) List<CartItem> items,
    @Default(false) bool isHydrated,
  }) = _CartState;

  bool get isEmpty => items.isEmpty;

  int get totalItemCount =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      items.fold<double>(0, (sum, item) => sum + item.lineTotal);

  double get deliveryCharge =>
      items.isEmpty ? 0.0 : AppConstants.deliveryCharge;

  double get grandTotal => subtotal + deliveryCharge;
}
