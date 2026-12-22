import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/paginated_products.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class GetProducts {
  const GetProducts(this._repository);

  final ProductRepository _repository;

  Future<Result<PaginatedProducts>> call({
    int limit = 10,
    int skip = 0,
  }) {
    return _repository.getProducts(limit: limit, skip: skip);
  }
}

