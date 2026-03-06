import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_book_data_state.freezed.dart';

@freezed
class OwnerBookDataState with _$OwnerBookDataState {
  const factory OwnerBookDataState.idle({
    @Default(null) ContractInfoResponse? contract,
  }) = OwnerBookDataStateIdle;

  const factory OwnerBookDataState.busy() = OwnerBookDataStateBusy;
  const factory OwnerBookDataState.error(String msg,{ AppError? err}) =
      OwnerBookDataStateError;
}
