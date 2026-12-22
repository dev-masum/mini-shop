import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class GetProductDetail {
  const GetProductDetail(this._repository);

  final ProductRepository _repository;

  Future<Result<Product>> call(int id) => _repository.getProductDetail(id);
}

