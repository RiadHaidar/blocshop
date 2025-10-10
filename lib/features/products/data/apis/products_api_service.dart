import 'package:blocshop/core/networking/api_constants.dart';
import 'package:blocshop/features/products/data/apis/products_api_constants.dart';
import 'package:blocshop/features/products/data/models/categories_response.dart';
import 'package:blocshop/features/products/data/models/get_product_response.dart';
import 'package:blocshop/features/products/data/models/products_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'products_api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ProductsApiService {

  factory ProductsApiService(Dio dio) = _ProductsApiService;

  @GET(ProductsApiConstants.products)
  Future<ProductsResponse> getProducts();

  @GET(ProductsApiConstants.categories)
  Future<CategoriesResponse> getCategories();

  @GET(ProductsApiConstants.productById)
  Future<GetProductResponse> getProductById(@Path('id') String id);
}


