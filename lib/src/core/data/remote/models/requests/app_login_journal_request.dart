import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_login_journal_request.freezed.dart';
part 'app_login_journal_request.g.dart';

@freezed
class AppLoginJournalRequest with _$AppLoginJournalRequest {
  const AppLoginJournalRequest._();

  @JsonSerializable(explicitToJson: true)
  const factory AppLoginJournalRequest({
    @Default(4) int appId,
    required int userId,
    required String userName,
    @Default('') String? userFullName,
    @Default('') String? userRemark,
    @Default('') String? deviceLog,
    @Default('') String? deviceImei,
    @Default('') String? geoLatitude,
    @Default('') String? geoLongitude,
    @Default('') String? geoAddress,
    @Default('') String? geoLocationLog,
  }) = _AppLoginJournalRequest;

  factory AppLoginJournalRequest.fromJson(Map<String, dynamic> json) =>
      _$AppLoginJournalRequestFromJson(json);
}
/*
{
    "appId": 4,
    "userId": 134,
    "userName": "tclinh",
    "userFullName": "Trần Cẩm Linh",
    "userRemark": "user remark",
    "deviceLog": "device log",
    "deviceImei": "device imei",
    "geoLatitude": "geoLatitude",
    "geoLongitude": "geoLongitude",
    "geoAddress": "geoAddress",
    "geoLocationLog": "geoLocationLog"
}
*/