import 'package:back_officemape/src/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request.freezed.dart';
part 'login_request.g.dart';

@freezed
class LoginRequest with _$LoginRequest {
  const LoginRequest._();
  @JsonSerializable(explicitToJson: true)
  const factory LoginRequest({
    required String username,
    required String password,
    @JsonKey(name: 'grant_type') @Default('password') String grantType,
    @JsonKey(name: 'client_id') @Default(2) num clientId,
    @JsonKey(name: 'client_secret')
    @Default(EnvConfig.clientSecret)
    String clientSecret,
    @Default('') String scope,
    @JsonKey(name: 'user_activity')
    @Default('backoffice-app')
    String userActivity,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

/** 
'username': username,
'password': password,
'grant_type': 'password',
'client_id': 2,
'client_secret': EnvConfig.clientSecret,
'scope': '',
'user_activity': 'backoffice-app'
*/