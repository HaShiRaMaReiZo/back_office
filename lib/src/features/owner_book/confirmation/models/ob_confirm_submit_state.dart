
import 'package:back_officemape/src/core/base/error.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ob_confirm_submit_state.freezed.dart';


@freezed
class ObConfirmSubmitState with _$ObConfirmSubmitState {
  const factory ObConfirmSubmitState.idle() = ObConfirmSubmitStateIdle;

  const factory ObConfirmSubmitState.loading() = ObConfirmSubmitStateLoading;

  const factory ObConfirmSubmitState.success(msg) =
      ObConfirmSubmitStateSuccess;

  const factory ObConfirmSubmitState.failed(msg,{AppError? error}) = ObConfirmSubmitStateFailed;
}
