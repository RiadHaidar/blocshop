

import 'package:blocshop/features/login/data/models/login_response.dart';

sealed class LoginStates {}
final class LoginLoadingState extends LoginStates {}
final class LoginSuccessState extends LoginStates {
  final LoginResponse response;
  LoginSuccessState({required this.response});
}
final class LoginFailureState extends LoginStates {
	final String message;
	LoginFailureState({required this.message});
}