import 'package:back_officemape/src/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ob_journal_condition_request.freezed.dart';
part 'ob_journal_condition_request.g.dart';

@freezed
class ObJournalConditionRequest with _$ObJournalConditionRequest {
  const ObJournalConditionRequest._();
  @JsonSerializable(explicitToJson: true)
  const factory ObJournalConditionRequest({
    @CustomDateTimeConverter() required DateTime fromDate,
    @CustomDateTimeConverter() required DateTime toDate,
    required String checkResult,
  }) = _ObJournalConditionRequest;

  factory ObJournalConditionRequest.fromJson(Map<String, dynamic> json) =>
      _$ObJournalConditionRequestFromJson(json);
}

/*
{
    "fromDate": "2023-06-01",
    "toDate": "2023-06-01",
    "checkResult": "pending"
}
*/

@freezed
class ObJournalConfirmRequest with _$ObJournalConfirmRequest {
  const ObJournalConfirmRequest._();
  const factory ObJournalConfirmRequest({
    required String journalIds,
  }) = _ObJournalConfirmRequest;

  factory ObJournalConfirmRequest.fromJson(Map<String, dynamic> json) =>
      _$ObJournalConfirmRequestFromJson(json);
}

//{'journalIds': journalIds}