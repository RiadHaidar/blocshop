import 'package:blocshop/core/networking/api_result.dart';
import 'package:blocshop/features/products/data/apis/products_api_service.dart';
import 'package:blocshop/features/products/data/models/categories_response.dart';
import 'package:blocshop/features/products/data/models/get_product_response.dart';
import 'package:blocshop/features/products/data/models/products_response.dart';

class ProductsRepo {

  final ProductsApiService _productsApiService;

  ProductsRepo(this._productsApiService);

  Future<ApiResult<ProductsResponse>> getProducts() async {
    try {
      final result = await _productsApiService.getProducts();
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  Future<ApiResult<CategoriesResponse>> getCategories() async {
    try {
      final result = await _productsApiService.getCategories();
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  Future<ApiResult<GetProductResponse>> getProductById(String id) async {
    try {
      final result = await _productsApiService.getProductById(id);
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }
}


