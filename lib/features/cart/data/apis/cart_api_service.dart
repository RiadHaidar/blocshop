import 'package:blocshop/core/networking/api_constants.dart';
import 'package:blocshop/features/cart/data/apis/cart_api_constants.dart';
import 'package:blocshop/features/cart/data/models/cart_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'cart_api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class CartApiService {
  factory CartApiService(Dio dio) = _CartApiService;

  @GET(CartApiConstants.cart)
  Future<CartResponse> getCart();
}
