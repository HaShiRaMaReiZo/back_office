import 'package:back_officemape/src/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ownerbook_status_request.freezed.dart';
part 'ownerbook_status_request.g.dart';

@freezed
class OwnerbookStatusRequest with _$OwnerbookStatusRequest {
  const OwnerbookStatusRequest._();
  @JsonSerializable(explicitToJson: true)
  const factory OwnerbookStatusRequest({
    required String ownerBookStatus,
    @CustomDateTimeConverter()  DateTime? ownerBookExpiryDate,
    String? plateNo,
    String? merchantPhoneNumber,
    String? geoLatitude,
    String? geoLongitude,
    String? geoAddress,
    String? journalRemark,
    required String checkResult,
  }) = _OwnerbookStatusRequest;

  factory OwnerbookStatusRequest.fromJson(Map<String, dynamic> json) =>
      _$OwnerbookStatusRequestFromJson(json);
}
/*
{
                'ownerBookStatus': _obStatusSelected,
                'ownerBookExpiryDate':
                    DateFormat('yyyy-MM-dd').format(_obExpiryDateSelected),
                'journalRemark': _journalRemarkController.text.trim(),
                'plateNo': _plateNoController.text.trim(),
                'geoLatitude': _locationTracking["geoLatitude"] != null
                    ? _locationTracking["geoLatitude"]
                    : null,
                'geoLongitude': _locationTracking["geoLongitude"] != null
                    ? _locationTracking["geoLongitude"]
                    : null,
                'geoAddress': _locationTracking["geoAddress"] != null
                    ? _locationTracking["geoAddress"]
                    : null,
                'checkResult':
                    widget.selectedAction == 'update' ? 'pending' : 'edited',
              }

{
    "ownerBookStatus": "backoffice", 
    "ownerBookExpiryDate": "2023-03-31",
    "journalRemark": "remark 123",
    "plateNo": "plateNo 123",
    "geoLatitude": "geoLatitude 123",
    "geoLongitude": "geoLongitude 123",
    "geoAddress": "geoAddress 123",
    "checkResult": "pending",
    "merchantPhoneNumber": "0935045389"
}
*/
