import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/category_model.dart';
import '../models/paginated_products_model.dart';
import '../models/product_model.dart';

part 'product_api_client.g.dart';

@RestApi()
abstract class ProductApiClient {
  factory ProductApiClient(Dio dio, {String? baseUrl}) = _ProductApiClient;

  @GET('/products')
  Future<PaginatedProductsModel> getProducts({
    @Query('limit') required int limit,
    @Query('skip') required int skip,
  });

  @GET('/products/search')
  Future<PaginatedProductsModel> searchProducts({
    @Query('q') required String query,
    @Query('limit') required int limit,
    @Query('skip') required int skip,
  });

  @GET('/products/categories')
  Future<List<CategoryModel>> getCategories();

  @GET('/products/category/{slug}')
  Future<PaginatedProductsModel> getProductsByCategory({
    @Path('slug') required String slug,
    @Query('limit') required int limit,
    @Query('skip') required int skip,
  });

  @GET('/products/{id}')
  Future<ProductModel> getProductDetail(@Path('id') int id);
}
