import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

@lazySingleton
class GetCartItems {
  const GetCartItems(this._repository);

  final CartRepository _repository;

  Future<Result<List<CartItem>>> call() => _repository.getCartItems();
}

