import 'package:blocshop/core/networking/api_result.dart';
import 'package:blocshop/features/cart/data/repos/cart_repo.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartStates> {
  final CartRepo _repo;

  CartCubit(this._repo) : super(CartInitial());

  Future<void> getCart() async {
    emit(CartLoading());
    final result = await _repo.getCart();
    result.when(
      success: (data) => emit(CartSuccess(data)),
      failure: (error) => emit(CartFailure(error)),
    );
  }
}
