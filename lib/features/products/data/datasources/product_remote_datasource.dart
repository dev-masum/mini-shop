import 'package:injectable/injectable.dart';

import '../../../../core/network/dio_client.dart';
import '../models/category_model.dart';
import '../models/paginated_products_model.dart';
import '../models/product_model.dart';
import 'product_api_client.dart';

abstract interface class ProductRemoteDataSource {
  Future<PaginatedProductsModel> getProducts({
    required int limit,
    required int skip,
  });

  Future<PaginatedProductsModel> searchProducts({
    required String query,
    required int limit,
    required int skip,
  });

  Future<List<CategoryModel>> getCategories();

  Future<PaginatedProductsModel> getProductsByCategory({
    required String slug,
    required int limit,
    required int skip,
  });

  Future<ProductModel> getProductDetail(int id);
}

@LazySingleton(as: ProductRemoteDataSource)
class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  const ProductRemoteDataSourceImpl(this._apiClient, this._dioClient);

  final ProductApiClient _apiClient;
  final DioClient _dioClient;

  @override
  Future<PaginatedProductsModel> getProducts({
    required int limit,
    required int skip,
  }) =>
      _dioClient.guard(
        'getProducts',
        () => _apiClient.getProducts(limit: limit, skip: skip),
      );

  @override
  Future<PaginatedProductsModel> searchProducts({
    required String query,
    required int limit,
    required int skip,
  }) =>
      _dioClient.guard(
        'searchProducts',
        () => _apiClient.searchProducts(
          query: query,
          limit: limit,
          skip: skip,
        ),
      );

  @override
  Future<List<CategoryModel>> getCategories() => _dioClient.guard(
        'getCategories',
        _apiClient.getCategories,
      );

  @override
  Future<PaginatedProductsModel> getProductsByCategory({
    required String slug,
    required int limit,
    required int skip,
  }) =>
      _dioClient.guard(
        'getProductsByCategory',
        () => _apiClient.getProductsByCategory(
          slug: slug,
          limit: limit,
          skip: skip,
        ),
      );

  @override
  Future<ProductModel> getProductDetail(int id) => _dioClient.guard(
        'getProductDetail',
        () => _apiClient.getProductDetail(id),
      );
}
