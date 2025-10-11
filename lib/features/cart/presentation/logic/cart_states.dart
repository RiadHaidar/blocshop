import 'package:blocshop/features/cart/data/models/add_to_cart_response.dart';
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

// Add to Cart states
final class AddToCartLoading extends CartStates {}
final class AddToCartSuccess extends CartStates {
  final AddToCartResponse response;
  AddToCartSuccess(this.response);
}
final class AddToCartFailure extends CartStates {
  final String message;
  AddToCartFailure(this.message);
}

// Delete Cart Item states
final class DeleteCartItemLoading extends CartStates {}
final class DeleteCartItemSuccess extends CartStates {}
final class DeleteCartItemFailure extends CartStates {
  final String message;
  DeleteCartItemFailure(this.message);
}
