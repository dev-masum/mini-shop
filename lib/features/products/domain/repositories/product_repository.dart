import '../../../../core/error/result.dart';
import '../entities/category.dart';
import '../entities/paginated_products.dart';
import '../entities/product.dart';

abstract interface class ProductRepository {
  Future<Result<PaginatedProducts>> getProducts({
    required int limit,
    required int skip,
  });

  Future<Result<PaginatedProducts>> searchProducts({
    required String query,
    required int limit,
    required int skip,
  });

  Future<Result<List<Category>>> getCategories();

  Future<Result<PaginatedProducts>> getProductsByCategory({
    required String slug,
    required int limit,
    required int skip,
  });

  Future<Result<Product>> getProductDetail(int id);
}

