import 'package:back_officemape/src/core/base/error.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transfer_form_data_state.freezed.dart';

@freezed
class TransferFormDataState with _$TransferFormDataState {
  const factory TransferFormDataState.idle({
    @Default('') String formLink,
  }) = TransferFormDataStateIdle;

  const factory TransferFormDataState.busy() = TransferFormDataStateBusy;
  const factory TransferFormDataState.error(String msg,{ AppError? err}) =
      TransferFormDataStateError;
}
