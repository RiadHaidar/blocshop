


import 'package:blocshop/core/networking/api_result.dart';
import 'package:blocshop/features/login/data/apis/login_api_service.dart';
import 'package:blocshop/features/login/data/models/login_body_request.dart';
import 'package:blocshop/features/login/data/models/login_response.dart';

class LoginRepo {

final LoginApiService _loginApiService;

LoginRepo(this._loginApiService);



Future <ApiResult<LoginResponse>> login(String email, String password) async {

      try{

      final result= await _loginApiService.login(LoginBodyRequest(email:email,password:password));

      return ApiResult.success(result);

      }catch(e){
        return ApiResult.failure(e.toString());
      }

}

}