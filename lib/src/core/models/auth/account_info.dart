import 'package:back_officemape/src/core/data/remote/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_info.freezed.dart';

@freezed
class AccountInfo with _$AccountInfo {
  AccountInfo._();

  factory AccountInfo({
    required int userId,
    int? userWorkplaceId,
    String? username,
    String? accessToken,
    List<String>? assigments,
  }) = _AccountInfo;

  bool get isAccessGranted =>
      this.assigments != null &&
      this.assigments!.isNotEmpty &&
      (this.assigments!.contains('boapp-ob-followup') ||
          this.assigments!.contains('boapp-ob-confirmation'));

  static AccountInfo fromResponse(AuthResponse data) {
    var user = data.user;
    return AccountInfo(
        userId: user.userId,
        userWorkplaceId: user.workPlaceId,
        username: user.userName,
        accessToken: data.accessToken,
        assigments: user.assignments);
  }
}
