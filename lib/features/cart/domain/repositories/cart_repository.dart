import '../../../../core/error/result.dart';
import '../entities/cart_item.dart';

abstract interface class CartRepository {
  Future<Result<List<CartItem>>> getCartItems();
  Future<Result<void>> saveCartItems(List<CartItem> items);
}

