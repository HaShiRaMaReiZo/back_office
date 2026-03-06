import 'dart:io';

import 'package:back_officemape/src/core/core.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  final LocalAuthProvider _authProvider;
  AuthInterceptor(this._authProvider);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final prefs = PrefsStore(await SharedPreferences.getInstance());
    final token = prefs.accessToken;
    if (!token.isNullOrEmpty) {
      options.headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    return super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.type == DioExceptionType.badResponse &&
        err.response?.statusCode == 401) {
      _authProvider.logout();
    }
    super.onError(err, handler);
  }
}
