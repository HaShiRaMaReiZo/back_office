
import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/models/ownerbook/ownerbook_journal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ob_journal_data_state.freezed.dart';

@freezed
class ObJournalDataState with _$ObJournalDataState {
  const factory ObJournalDataState.idle({
    @Default([]) List<OwnerbookJournal> journals,
  }) = ObJournalDataStateIdle;

  const factory ObJournalDataState.loading() = ObJournalDataStateLoading;
  const factory ObJournalDataState.failed(String msg,{ AppError? error}) =
      ObJournalDataStateFailed;
}
