import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/constants/api_constants.dart';
import '../models/category_model.dart';
import '../models/paginated_products_model.dart';
import '../models/product_model.dart';

part 'product_api_client.g.dart';

@RestApi()
abstract class ProductApiClient {
  factory ProductApiClient(Dio dio, {String? baseUrl}) = _ProductApiClient;

  @GET(ApiConstants.products)
  Future<PaginatedProductsModel> getProducts({
    @Query('limit') required int limit,
    @Query('skip') required int skip,
  });

  @GET(ApiConstants.searchProducts)
  Future<PaginatedProductsModel> searchProducts({
    @Query('q') required String query,
    @Query('limit') required int limit,
    @Query('skip') required int skip,
  });

  @GET(ApiConstants.categories)
  Future<List<CategoryModel>> getCategories();

  @GET(ApiConstants.productsByCategory)
  Future<PaginatedProductsModel> getProductsByCategory({
    @Path('slug') required String slug,
    @Query('limit') required int limit,
    @Query('skip') required int skip,
  });

  @GET(ApiConstants.productDetail)
  Future<ProductModel> getProductDetail(@Path('id') int id);
}
