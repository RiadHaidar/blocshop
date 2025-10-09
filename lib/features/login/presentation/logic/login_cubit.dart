

import 'package:blocshop/core/networking/api_result.dart';
import 'package:blocshop/core/services/authentication_service.dart';
import 'package:blocshop/features/login/data/repos/login_repo.dart';
import 'package:blocshop/features/login/presentation/logic/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit  extends Cubit<LoginStates> {

  final LoginRepo _loginRepo;
  LoginCubit(this._loginRepo): super(LoginLoadingState());




    void login(String email,String password)async{
      emit(LoginLoadingState());

      final result = await _loginRepo.login(email,password);

      result.when(success: (response)async{

        await AuthenticationService().setToken(response.accessToken,
        response.expiresAtUtc
        );
        emit(LoginSuccessState(response: response));  
      }, failure: (error){

        emit(LoginFailureState(message: error));
      });
    }

}