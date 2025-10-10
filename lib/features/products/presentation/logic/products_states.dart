import 'package:blocshop/features/products/data/models/categories_response.dart';
import 'package:blocshop/features/products/data/models/get_product_response.dart';
import 'package:blocshop/features/products/data/models/products_response.dart';

sealed class ProductsStates {}

// Initial
final class ProductsInitial extends ProductsStates {}

// Products states
final class ProductsLoading extends ProductsStates {}
final class ProductsSuccess extends ProductsStates {
  final ProductsResponse response;
  ProductsSuccess(this.response);
}
final class ProductsFailure extends ProductsStates {
  final String message;
  ProductsFailure(this.message);
}

// Categories states
final class CategoriesLoading extends ProductsStates {}
final class CategoriesSuccess extends ProductsStates {
  final CategoriesResponse response;
  CategoriesSuccess(this.response);
}
final class CategoriesFailure extends ProductsStates {
  final String message;
  CategoriesFailure(this.message);
}

// Product Detail states
final class ProductDetailLoading extends ProductsStates {}
final class ProductDetailSuccess extends ProductsStates {
  final GetProductResponse response;
  ProductDetailSuccess(this.response);
}
final class ProductDetailFailure extends ProductsStates {
  final String message;
  ProductDetailFailure(this.message);
}

