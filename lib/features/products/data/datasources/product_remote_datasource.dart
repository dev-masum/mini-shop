import 'package:injectable/injectable.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/observability/app_logger.dart';
import '../models/category_model.dart';
import '../models/paginated_products_model.dart';
import '../models/product_model.dart';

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
  const ProductRemoteDataSourceImpl(this._dioClient, this._logger);

  final DioClient _dioClient;
  final AppLogger _logger;
  static const _tag = 'PRODUCT_DS';

  @override
  Future<PaginatedProductsModel> getProducts({
    required int limit,
    required int skip,
  }) {
    return _fetchPaginated(
      ApiConstants.products,
      queryParameters: {'limit': limit, 'skip': skip},
    );
  }

  @override
  Future<PaginatedProductsModel> searchProducts({
    required String query,
    required int limit,
    required int skip,
  }) {
    return _fetchPaginated(
      ApiConstants.searchProducts,
      queryParameters: {'q': query, 'limit': limit, 'skip': skip},
    );
  }

  @override
  Future<PaginatedProductsModel> getProductsByCategory({
    required String slug,
    required int limit,
    required int skip,
  }) {
    return _fetchPaginated(
      ApiConstants.productsByCategory(slug),
      queryParameters: {'limit': limit, 'skip': skip},
    );
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await _dioClient.get<dynamic>(ApiConstants.categories);
    try {
      final raw = response.data;
      if (raw is! List) {
        throw const FormatException('Expected a JSON list for categories');
      }
      return raw
          .map(
            (item) => CategoryModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(growable: false);
    } on FormatException catch (e, st) {
      _logger.error(_tag, 'Failed to parse categories response', error: e, stackTrace: st);
      throw const ServerException('Invalid categories response from server.');
    } on TypeError catch (e, st) {
      _logger.error(_tag, 'Type error parsing categories response', error: e, stackTrace: st);
      throw const ServerException('Invalid categories response from server.');
    }
  }

  @override
  Future<ProductModel> getProductDetail(int id) async {
    final response = await _dioClient.get<dynamic>(
      ApiConstants.productDetail(id),
    );
    try {
      final raw = response.data;
      if (raw is! Map<String, dynamic>) {
        throw const FormatException('Expected a JSON object for product detail');
      }
      return ProductModel.fromJson(raw);
    } on FormatException catch (e, st) {
      _logger.error(_tag, 'Failed to parse product detail ($id)', error: e, stackTrace: st);
      throw const ServerException('Invalid product response from server.');
    } on TypeError catch (e, st) {
      _logger.error(_tag, 'Type error parsing product detail ($id)', error: e, stackTrace: st);
      throw const ServerException('Invalid product response from server.');
    }
  }

  Future<PaginatedProductsModel> _fetchPaginated(
    String path, {
    required Map<String, dynamic> queryParameters,
  }) async {
    final response = await _dioClient.get<dynamic>(
      path,
      queryParameters: queryParameters,
    );
    try {
      final raw = response.data;
      if (raw is! Map<String, dynamic>) {
        throw FormatException('Expected JSON object from $path');
      }
      return PaginatedProductsModel.fromJson(raw);
    } on FormatException catch (e, st) {
      _logger.error(_tag, 'Failed to parse paginated response from $path', error: e, stackTrace: st);
      throw const ServerException('Invalid product list response from server.');
    } on TypeError catch (e, st) {
      _logger.error(_tag, 'Type error parsing paginated response from $path', error: e, stackTrace: st);
      throw const ServerException('Invalid product list response from server.');
    }
  }
}

