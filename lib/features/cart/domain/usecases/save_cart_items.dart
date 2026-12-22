import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

@lazySingleton
class SaveCartItems {
  const SaveCartItems(this._repository);

  final CartRepository _repository;

  Future<Result<void>> call(List<CartItem> items) =>
      _repository.saveCartItems(items);
}

