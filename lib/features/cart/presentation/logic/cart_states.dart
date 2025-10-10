import 'package:blocshop/features/cart/data/models/cart_response.dart';

sealed class CartStates {}

// Initial
final class CartInitial extends CartStates {}

// Get Cart states
final class CartLoading extends CartStates {}
final class CartSuccess extends CartStates {
  final CartResponse response;
  CartSuccess(this.response);
}
final class CartFailure extends CartStates {
  final String message;
  CartFailure(this.message);
}
