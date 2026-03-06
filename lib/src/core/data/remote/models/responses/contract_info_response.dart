import 'package:back_officemape/src/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'contract_info_response.freezed.dart';
part 'contract_info_response.g.dart';

@freezed
class ContractInfoResponse with _$ContractInfoResponse {
  const ContractInfoResponse._();
  @JsonSerializable(explicitToJson: true)
  const factory ContractInfoResponse({
    required int contractId,
    required String contractNo,
    required String contractDate,
    required int customerId,
    @JsonKey(name: 'customerFullName')
    required String customerName, // customerFullName
    @JsonKey(name: 'statusName') required String contractStatus, // statusName
    required int assetId,
    @Default('') String? plateNo,
    @Default('') String? chassisNo,
    @Default('') String? engineNo,
    @CustomBoolConverter() @Default(false) bool ownerBookReceived,
    @Default(OBstatus.pending) OBstatus ownerBookStatus,
    @CustomDateTimeConverter() DateTime? ownerBookExpiryDate,
    String? ownerBookPathPage1,
    String? ownerBookPathPage2,
    String? productName,
    String? merchantName,
    String? salesAreaName,
  }) = _ContractInfoResponse;

  factory ContractInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$ContractInfoResponseFromJson(json);

  OwnerBookData toDomainOwnerBookData() {
    return OwnerBookData(
        contractId: contractId,
        assetId: assetId,
        contractNo: contractNo,
        plateNo: plateNo,
        isReceived: ownerBookReceived,
        status: ownerBookStatus,
        expiryDate: ownerBookExpiryDate);
  }
}

@freezed
class OwnerBookData with _$OwnerBookData {
  const OwnerBookData._();
  const factory OwnerBookData({
    required int contractId,
    required int assetId,
    @Default('') String? contractNo,
    @Default('') String? plateNo,
    @CustomBoolConverter() @Default(false) bool isReceived,
    @Default(OBstatus.pending) OBstatus status,
    @CustomDateTimeConverter() DateTime? expiryDate,
    String? merchantPhoneNo,
    String? remark,
  }) = _OwnerBookData;

  factory OwnerBookData.fromJson(Map<String, dynamic> json) =>
      _$OwnerBookDataFromJson(json);
}
