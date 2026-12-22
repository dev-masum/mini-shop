import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/paginated_products.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class GetProductsByCategory {
  const GetProductsByCategory(this._repository);

  final ProductRepository _repository;

  Future<Result<PaginatedProducts>> call({
    required String slug,
    int limit = 10,
    int skip = 0,
  }) {
    return _repository.getProductsByCategory(
      slug: slug,
      limit: limit,
      skip: skip,
    );
  }
}

