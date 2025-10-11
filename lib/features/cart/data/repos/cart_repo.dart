import 'package:blocshop/core/networking/api_result.dart';
import 'package:blocshop/features/cart/data/apis/cart_api_service.dart';
import 'package:blocshop/features/cart/data/models/add_to_cart_request.dart';
import 'package:blocshop/features/cart/data/models/add_to_cart_response.dart';
import 'package:blocshop/features/cart/data/models/cart_response.dart';

class CartRepo {
  final CartApiService _cartApiService;

  CartRepo(this._cartApiService);

  Future<ApiResult<CartResponse>> getCart() async {
    try {
      final result = await _cartApiService.getCart();
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  Future<ApiResult<AddToCartResponse>> addToCart(AddToCartRequest request) async {
    try {
      final result = await _cartApiService.addToCart(request);
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  Future<ApiResult<void>> deleteCartItem(String id) async {
    try {
      await _cartApiService.deleteCartItem(id);
      return ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }
}
