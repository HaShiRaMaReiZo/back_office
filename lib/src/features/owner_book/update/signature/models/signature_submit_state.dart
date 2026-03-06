
import 'package:freezed_annotation/freezed_annotation.dart';

part 'signature_submit_state.freezed.dart';


@freezed
class SignatureSubmitState with _$SignatureSubmitState {
  const factory SignatureSubmitState.idle() = SignatureSubmitStateIdle;

  const factory SignatureSubmitState.busy() = SignatureSubmitStateBusy;

  const factory SignatureSubmitState.success(msg) =
      SignatureSubmitStateSuccess;

  const factory SignatureSubmitState.error(msg) = SignatureSubmitStateError;
}
