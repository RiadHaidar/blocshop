  import 'package:blocshop/features/products/data/models/categories_response.dart';

sealed class CategoriesStates {}
  final class CategoriesInitial extends CategoriesStates {}
  final class CategoriesLoading extends CategoriesStates {}
  final class CategoriesSuccess extends CategoriesStates {
    final CategoriesResponse response;
    CategoriesSuccess(this.response);
  }
  final class CategoriesFailure extends CategoriesStates {
    final String message;
    CategoriesFailure(this.message);
  }