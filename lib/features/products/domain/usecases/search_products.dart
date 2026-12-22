import 'package:injectable/injectable.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/result.dart';
import '../entities/paginated_products.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class SearchProducts {
  const SearchProducts(this._repository);

  final ProductRepository _repository;

  Future<Result<PaginatedProducts>> call({
    required String query,
    int limit = ApiConstants.pageSize,
    int skip = 0,
  }) {
    return _repository.searchProducts(query: query, limit: limit, skip: skip);
  }
}

