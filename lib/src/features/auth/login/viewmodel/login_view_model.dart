import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/repositories/auth_repository.dart';
import 'package:flutter/foundation.dart';

import 'login_form_state.dart';
import 'login_submit_state.dart';

class LoginViewModel extends ChangeNotifier {
  AuthRepository repo;

  LoginViewModel(this.repo) {
    if (kDebugMode) {
      setFormState(formState.copyWith(userName: 'tclinh', password: 'welcome'));
    }
  }

  LoginFormState formState = const LoginFormState();
  LoginSubmitState submitState = const LoginSubmitStateIdle();

  bool get isLoading => (submitState is LoginSubmitStateLoading);

  bool get enableLoginButton =>
      (!formState.userName.isNullOrEmpty) &&
      (!formState.password.isNullOrEmpty);

  setFormState(LoginFormState value) {
    formState = value;
    notifyListeners();
  }

  updateUserName(String name) {
    setFormState(formState.copyWith(userName: name));
  }

  updatePassword(String pwd) {
    setFormState(formState.copyWith(password: pwd));
  }

  setSubmitState(LoginSubmitState value) {
    submitState = value;
    notifyListeners();
  }

  resetSubmitState() {
    setSubmitState(const LoginSubmitStateIdle());
  }

  login() async {
    setSubmitState(const LoginSubmitStateLoading());
    final res = await repo.login(
      username: formState.userName,
      password: formState.password,
    );

    final newState = res.when(
        success: (data) => LoginSubmitStateSuccess(data),
        failed: (msg, error) => LoginSubmitStateFailed(msg, error: error));
    setSubmitState(newState);
  }
}
