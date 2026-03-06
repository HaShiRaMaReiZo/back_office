import 'package:back_officemape/src/core/data/remote/models/responses/auth/account_info_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_auth_response.freezed.dart';
part 'login_auth_response.g.dart';

@freezed
class LoginAuthResponse with _$LoginAuthResponse {
  const LoginAuthResponse._();

  @JsonSerializable(explicitToJson: true)
  const factory LoginAuthResponse({
    required TokenResponse token,
    required UserResponse user,
  }) = _LoginAuthResponse;

  factory LoginAuthResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginAuthResponseFromJson(json);

  AuthResponse toAuthResponse() {
    return AuthResponse(
      success: 1,
      accessToken: token.accessToken,
      user: AuthResponseUser(
        userId: user.userId,
        userName: user.userName,
        userFullName: user.userFullName,
        posId: user.posId,
        workPlaceId: user.workPlaceId,
        salesAreaId: user.salesAreaId,
        checkDeviceImei: user.checkDeviceImei,
        userType: user.userType,
        phoneExtension: user.phoneExtension,
        userRemark: user.userRemark,
        noticeEmail: user.noticeEmail,
        noticeMobile: user.noticeMobile,
        userImagePath: user.userImagePath,
        phoneAgentId: user.phoneAgentId,
        assignments: user.assignments,
      ),
    );
  }
}

@freezed
class UserResponse with _$UserResponse {
  const factory UserResponse({
    required int userId,
    String? userName,
    String? userFullName,
    int? posId,
    int? workPlaceId,
    int? salesAreaId,
    dynamic checkDeviceImei,
    String? userType,
    dynamic phoneExtension,
    dynamic userRemark,
    String? noticeEmail,
    String? noticeMobile,
    String? userImagePath,
    String? phoneAgentId,
    List<String>? assignments,
  }) = _UserResponse;

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}

@freezed
class TokenResponse with _$TokenResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory TokenResponse({
    @JsonKey(name: 'token_type') String? tokenType,
    @JsonKey(name: 'expires_in') required int expiresIn,
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'refresh_token') required String refreshToken,
  }) = _TokenResponse;

  factory TokenResponse.fromJson(Map<String, dynamic> json) =>
      _$TokenResponseFromJson(json);
}
