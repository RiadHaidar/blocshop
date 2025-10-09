


import 'package:blocshop/core/networking/api_constants.dart';
import 'package:blocshop/features/login/data/apis/login_api_constants.dart';
import 'package:blocshop/features/login/data/models/login_body_request.dart';
import 'package:blocshop/features/login/data/models/login_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'login_api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)

abstract class LoginApiService {

factory LoginApiService(Dio dio) = _LoginApiService;





 @POST(LoginApiConstants.login)
  Future<LoginResponse> login(
    @Body() LoginBodyRequest loginRequestBody
  );
}
