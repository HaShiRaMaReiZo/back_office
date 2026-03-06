import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_info_response.freezed.dart';
part 'account_info_response.g.dart';

@freezed
class AuthResponse with _$AuthResponse {
  @JsonSerializable(explicitToJson: true)
  factory AuthResponse({
    required int success,
    required AuthResponseUser user,
    required String accessToken,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}

@freezed
class AuthResponseUser with _$AuthResponseUser {
  factory AuthResponseUser({
    required int userId,
    dynamic phoneAgentId,
    dynamic phoneExtension,
    String? userType,
    String? userImagePath,
    String? userName,
    String? userFullName,
    dynamic userRemark,
    int? workPlaceId,
    int? salesAreaId,
    int? posId,
    dynamic checkDeviceImei,
    String? noticeEmail,
    String? noticeMobile,
    List<String>? assignments,
  }) = _AuthResponseUser;

  factory AuthResponseUser.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseUserFromJson(json);
}
