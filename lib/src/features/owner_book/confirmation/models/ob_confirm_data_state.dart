import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/models/ownerbook/ownerbook_journal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ob_confirm_data_state.freezed.dart';

@freezed
class ObConfirmDataState with _$ObConfirmDataState {
  const factory ObConfirmDataState.idle(
      {@Default([]) List<OwnerbookJournal> journals}) = ObConfirmDataStateIdle;

  const factory ObConfirmDataState.loading() = ObConfirmDataStateLoading;
  const factory ObConfirmDataState.failed(String msg, {AppError? error}) =
      ObConfirmDataStateFailed;
}
