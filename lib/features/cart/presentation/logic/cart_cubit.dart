import 'package:blocshop/core/networking/api_result.dart';
import 'package:blocshop/features/cart/data/models/add_to_cart_request.dart';
import 'package:blocshop/features/cart/data/repos/cart_repo.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartStates> {
  final CartRepo _repo;

  CartCubit(this._repo) : super(CartInitial()) {
    getCart();
  }

  void getCart() async {
    emit(CartLoading());
    final result = await _repo.getCart();
    result.when(
      success: (data) => emit(CartSuccess(data)),
      failure: (error) => emit(CartFailure(error)),
    );
  }

  Future<void> addToCart(String productId, int quantity) async {
    emit(AddToCartLoading());
    final request = AddToCartRequest(productId: productId, quantity: quantity);
    final result = await _repo.addToCart(request);
    result.when(
      success: (data) {
        emit(AddToCartSuccess(data));
        getCart(); // Refresh cart after adding
      },
      failure: (error) => emit(AddToCartFailure(error)),
    );
  }

  Future<void> deleteCartItem(String itemId) async {
    emit(DeleteCartItemLoading());
    final result = await _repo.deleteCartItem(itemId);
    result.when(
      success: (_) {
        emit(DeleteCartItemSuccess());
        getCart(); // Refresh cart after deleting
      },
      failure: (error) => emit(DeleteCartItemFailure(error)),
    );
  }
}
