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



  // Add more service registrations here as the app grows
}
