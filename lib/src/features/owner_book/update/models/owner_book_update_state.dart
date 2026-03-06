import 'package:freezed_annotation/freezed_annotation.dart';
part 'owner_book_update_state.freezed.dart';

@freezed
class OwnerBookUpdateState with _$OwnerBookUpdateState {
  const factory OwnerBookUpdateState.idle() = OwnerBookUpdateStateIdle;

  const factory OwnerBookUpdateState.busy() = OwnerBookUpdateStateBusy;

  const factory OwnerBookUpdateState.success(msg) = OwnerBookUpdateStateSuccess;

  const factory OwnerBookUpdateState.error(msg) = OwnerBookUpdateStateError;
}
