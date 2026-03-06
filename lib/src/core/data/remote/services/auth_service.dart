import 'package:back_officemape/src/core/data/remote/models/requests/change_password_request.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/api_response.dart';
import 'package:back_officemape/src/core/data/remote/api_client.dart';


part 'auth_service.g.dart';

@RestApi()
abstract class AuthService {
  factory AuthService() => _AuthService(ApiClient.client);

  @POST('/system/user/login')
  Future<LoginAuthResponse> login(@Body() LoginRequest request);

  @DELETE('/access_token')
  Future<void> logout();

  @POST('/system/user/change_password')
    Future<ApiResponse> changePassword(@Body() ChangePasswordRequest request);

}
