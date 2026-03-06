import 'package:freezed_annotation/freezed_annotation.dart';

part 'ownerbook_journal.freezed.dart';

@freezed
class OwnerbookJournal with _$OwnerbookJournal {
  const OwnerbookJournal._();
  const factory OwnerbookJournal({
    required int journalId,
    required int contractId,
    @Default('') String customerName,
    @Default('') String contractNo,
    @Default('') String contractDate,
    @Default('') String productName,
    JournalLog? journalFrom,
    JournalLog? journalTo,
    @Default('') String phoneNumber,
    String? remark,
    @Default('') String chassisNo,
    @Default('') String engineNo,
    @Default('') String checkResult,
    @Default(false) bool isChecked,
  }) = _OwnerbookJournal;

  //set checkedStateChanged(bool data) => isChecked = data; // optionally perform validation, etc

  OwnerbookJournal checkedStateChanged() =>  this.copyWith(isChecked: !isChecked); 

}

@freezed
class JournalLog with _$JournalLog {
  const JournalLog._();
  const factory JournalLog({
    @Default('') String status,
    @Default('') String expiryDate,
    @Default('') String plateNo,
  }) = _JournalLog;
}
