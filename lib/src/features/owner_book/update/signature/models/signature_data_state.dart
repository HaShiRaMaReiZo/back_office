import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'signature_data_state.freezed.dart';

@freezed
class SignatureDataState with _$SignatureDataState {
  const factory SignatureDataState.idle({
    @Default(null) SignatureImageModel? signature,
  }) = SignatureDataStateIdle;

  const factory SignatureDataState.busy() = SignatureDataStateBusy;
  const factory SignatureDataState.error(String msg,{ AppError? err}) =
      SignatureDataStateError;
}
