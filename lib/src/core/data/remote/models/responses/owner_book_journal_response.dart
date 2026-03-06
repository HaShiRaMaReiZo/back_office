import 'package:back_officemape/src/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_book_journal_response.freezed.dart';
part 'owner_book_journal_response.g.dart';

@freezed
class OwnerBookJournalResponse with _$OwnerBookJournalResponse {
  const OwnerBookJournalResponse._();
  @JsonSerializable(explicitToJson: true)
  factory OwnerBookJournalResponse({
    required int journalId,
    @Default('bo-app') String? journalSource,
    required int contractId,
    required int assetId,
    @Default(OBstatus.pending) OBstatus fromStatus,
    @CustomDateTimeConverter() DateTime? fromExpiryDate,
    String? fromPlateNo,
    @Default(OBstatus.pending) OBstatus toStatus,
    @CustomDateTimeConverter() DateTime? toExpiryDate,
    String? toPlateNo,
    String? merchantPhoneNumber,
    required String checkResult, // Extract ENUM
    @CustomDateTimeConverter() DateTime? dtChecked,
    int? personChecked,
    String? geoLatitude,
    String? geoLongitude,
    String? geoAddress,
    String? journalRemark,
    @CustomDateTimeConverter() DateTime? dtCreated,
    int? personCreated,
    @CustomDateTimeConverter() DateTime? dtUpdated,
    int? personUpdated,
    @CustomDateTimeConverter() DateTime? dtDeleted,
    int? personDeleted,
    required String contractNo,
    @CustomDateTimeConverter() DateTime? contractDate,
    required int customerId,
    String? customerFullName,
    String? productName,
    String? chassisNo,
    String? engineNo,
    @JsonKey(name: 'checked')
    @Default(false)
    @CustomBoolConverter()
    bool isChecked,
  }) = _OwnerBookJournalResponse;

  factory OwnerBookJournalResponse.fromJson(Map<String, dynamic> json) =>
      _$OwnerBookJournalResponseFromJson(json);

  OwnerbookJournal toDomainModel() {
    return OwnerbookJournal(
      journalId: journalId,
      contractId: contractId,
      customerName: customerFullName ?? '',
      contractNo: contractNo,
      contractDate: contractDate.format() ?? '',
      productName: productName ?? '',
      journalFrom: JournalLog(
          status: fromStatus.getName(),
          expiryDate: fromExpiryDate.format() ?? '',
          plateNo: fromPlateNo ?? ''),
      journalTo: JournalLog(
          status: toStatus.getName(),
          expiryDate: toExpiryDate.format() ?? '',
          plateNo: toPlateNo ?? ''),
      phoneNumber: merchantPhoneNumber ?? '',
      remark: journalRemark ?? '',
      chassisNo: chassisNo ?? '',
      engineNo: engineNo ?? '',
      isChecked: isChecked,
      checkResult: checkResult,
    );
  }
}

// @freezed
// class OwnerBookJournal with _$OwnerBookJournal {
//   const OwnerBookJournal._();
//   factory OwnerBookJournal({
 
//   }) = _OwnerBookJournal;

//   factory OwnerBookJournal.fromJson(Map<String, dynamic> json) =>
//       _$OwnerBookJournalFromJson(json);
// }

/*
[{journalId: 74485,
 journalSource: bo-app,
  contractId: 177959,
   assetId: 174225, 
   fromStatus: backoffice, 
   fromExpiryDate: 2023-08-30, 
   fromPlateNo: 74W/2233, 
   toStatus: backoffice,
    toExpiryDate: 2023-08-30, 
    toPlateNo: 74W/2233, 
    merchantPhoneNumber: 09454457120, 
    checkResult: pending,
     dtChecked: null,
      personChecked: null,
       geoLatitude: 16.7765317, 
       geoLongitude: 96.1617517,
        geoAddress: null, 
        journalRemark: null,
         dtCreated: 2023-05-31 13:05:58, 
         personCreated: 134, 
         dtUpdated: 2023-05-31 13:05:58, 
         personUpdated: 134, 
         dtDeleted: null, 
         personDeleted: null, 
         contractNo: N-171762-1-04-2005,
          contractDate: 2020-05-16, 
          customerId: 228697, 
          customerFullName: SAI THINGYAN MOE,
           productName: OWL CLICK 125}]
*/