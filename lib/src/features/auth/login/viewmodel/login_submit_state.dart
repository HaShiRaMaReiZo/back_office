import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_submit_state.freezed.dart';

@freezed
class LoginSubmitState with _$LoginSubmitState {
  const factory LoginSubmitState.idle() = LoginSubmitStateIdle;

  const factory LoginSubmitState.loading() = LoginSubmitStateLoading;

  const factory LoginSubmitState.success(AccountInfo data) =
      LoginSubmitStateSuccess;

  const factory LoginSubmitState.failed(String message, {AppError? error}) =
      LoginSubmitStateFailed;
}
