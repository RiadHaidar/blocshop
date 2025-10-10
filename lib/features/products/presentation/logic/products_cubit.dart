import 'package:blocshop/core/networking/api_result.dart';
import 'package:blocshop/features/products/data/repos/products_repo.dart';
import 'package:blocshop/features/products/presentation/logic/products_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsCubit extends Cubit<ProductsStates> {
  final ProductsRepo _repo;

  ProductsCubit(this._repo) : super(ProductsInitial(

  )){
       getCategories();
        getProducts();

  }

  void getProducts() async {
    emit(ProductsLoading());
    
    final result = await _repo.getProducts();
    result.when(
      success: (data) => emit(ProductsSuccess(data)),
      failure: (error) => emit(ProductsFailure(error)),
    );
  }

  Future<void> getCategories() async {
    emit(CategoriesLoading());
    final result = await _repo.getCategories();
    result.when(
      success: (data) => emit(CategoriesSuccess(data)),
      failure: (error) => emit(CategoriesFailure(error)),
    );
  }

  Future<void> getProductById(String id) async {
    emit(ProductDetailLoading());
    final result = await _repo.getProductById(id);
    result.when(
      success: (data) => emit(ProductDetailSuccess(data)),
      failure: (error) => emit(ProductDetailFailure(error)),
    );
  }
}
