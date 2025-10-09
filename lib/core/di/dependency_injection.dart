import 'package:blocshop/features/login/data/apis/login_api_service.dart';
import 'package:blocshop/features/login/data/repos/login_repo.dart';
import 'package:blocshop/features/login/presentation/logic/login_cubit.dart';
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

  // Add more service registrations here as the app grows
}
