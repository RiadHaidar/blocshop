import 'package:blocshop/core/networking/api_result.dart';
import 'package:blocshop/features/cart/data/apis/cart_api_service.dart';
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
}
