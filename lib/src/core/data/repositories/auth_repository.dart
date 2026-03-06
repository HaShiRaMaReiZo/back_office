import 'package:back_officemape/src/core/base/base_repository.dart';
import 'package:back_officemape/src/core/base/data_response.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/remote/models/api_response.dart';
import 'package:back_officemape/src/core/data/remote/models/requests/change_password_request.dart';
import 'package:back_officemape/src/core/data/remote/services/auth_service.dart';

class AuthRepository with BaseRepository {
  late AuthService _api;
  late PrefsStore _prefsStore;

  AuthRepository({required AuthService api, required PrefsStore prefsStore}) {
    _api = api;
    _prefsStore = prefsStore;
  }

  AccountInfo? get accountInfo {
    var response = _prefsStore.accountInfo;
    if (response == null) return null;
    return AccountInfo.fromResponse(response);
  }

  bool get isLoggedIn =>
      !_prefsStore.accessToken.isNullOrEmpty && _prefsStore.isAccessGrantedUser;

  Future<DataResponse<AccountInfo>> login({
    required String username,
    required String password,
  }) {
    return handleRequestApi<LoginAuthResponse, AccountInfo>(
      handleDataRequest: () => _api.login(LoginRequest(
        username: username,
        password: password,
      )),
      handleDataResponse: (LoginAuthResponse res) {
        _prefsStore.setAccountInfo(res.toAuthResponse());
        return AccountInfo(
            userId: res.user.userId,
            accessToken: res.token.accessToken,
            assigments: res.user.assignments);
      },
    );
  }

  Future<void> clearUserInfo() => _prefsStore.clearAccountInfo();

  Future<void> logout() async {
    // Clear local data first coz error could occur on api call!
    clearUserInfo();
    //_api.logout();
  }

  Future<DataResponse<String>> changePassword({
    required String username,
    required String oldPassword,
    required String newPassword,
  }) {
    return handleRequestApi(
      handleDataRequest: () {
        final request = ChangePasswordRequest(
          username: username,
          oldPassword: oldPassword,
          newPassword: newPassword,
          confirmNewPassword: newPassword,
        );
        return _api.changePassword(request);
      },
      handleDataResponse: (res) => res.messages ?? '',
    );
  }
}
