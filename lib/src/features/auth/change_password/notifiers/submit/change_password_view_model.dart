import 'package:back_officemape/src/core/data/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import '../form/change_password_form_state.dart';
import 'change_password_submit_state.dart';


class ChangePasswordViewModel extends ChangeNotifier {
  AuthRepository repo;

  ChangePasswordViewModel({required this.repo});

  ChangePasswordSubmitState state = const ChangePasswordSubmitState.idle();
  bool get isLoading => state is ChangePasswordSubmitStateLoading;

  emit(ChangePasswordSubmitState value) {
    state = value;
    notifyListeners();
  }

  submit(ChangePasswordFormState data) async {
    emit(const ChangePasswordSubmitState.loading());
    final res = await repo.changePassword(
      username: data.userName,
      newPassword: data.newPassword,
      oldPassword: data.oldPassword,
    );
    final newState = res.when(
      success: (data) => ChangePasswordSubmitState.success(data),
      failed: (message, error) => ChangePasswordSubmitStateFailed(message, error: error),
    );
    emit(newState);
  }
}
