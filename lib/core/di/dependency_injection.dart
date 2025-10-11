import 'package:blocshop/features/cart/data/apis/cart_api_service.dart';
import 'package:blocshop/features/cart/data/repos/cart_repo.dart';
import 'package:blocshop/features/cart/presentation/logic/cart_cubit.dart';
import 'package:blocshop/features/login/data/apis/login_api_service.dart';
import 'package:blocshop/features/login/data/repos/login_repo.dart';
import 'package:blocshop/features/login/presentation/logic/login_cubit.dart';
import 'package:blocshop/features/products/data/apis/products_api_service.dart';
import 'package:blocshop/features/products/data/repos/products_repo.dart';
import 'package:blocshop/features/products/presentation/logic/products_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:blocshop/core/networking/dio_factory.dart';
import 'package:blocshop/core/services/authentication_service.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Core services
  getIt.registerLazySingleton<AuthenticationService>(
    () => AuthenticationService(),
  );

  getIt.registerLazySingleton<Dio>(
    () => DioFactory.getDio(getIt<AuthenticationService>()),
  );


  getIt.registerLazySingleton<LoginApiService>(
    () => LoginApiService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<LoginRepo>(
    () => LoginRepo(getIt<LoginApiService>()),
  );

  getIt.registerLazySingleton<LoginCubit>(
    () => LoginCubit(getIt<LoginRepo>()),
  );


  getIt.registerLazySingleton<ProductsApiService>(()=> ProductsApiService(getIt<Dio>()));
  getIt.registerLazySingleton<ProductsRepo>(
    ()=> ProductsRepo(getIt<ProductsApiService>())

  );

  getIt.registerLazySingleton<ProductsCubit>(
    () => ProductsCubit(getIt<ProductsRepo>()),
  );

  getIt.registerLazySingleton<CartApiService>(
    () => CartApiService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<CartRepo>(
    () => CartRepo(getIt<CartApiService>()),
  );

  getIt.registerLazySingleton<CartCubit>(
    () => CartCubit(getIt<CartRepo>()),
  );

  // Add more service registrations here as the app grows
}
