import 'dart:convert';
import 'dart:io';

import 'package:back_officemape/src/core/base/base_repository.dart';
import 'package:back_officemape/src/core/base/data_response.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/remote/models/api_response.dart';
import 'package:back_officemape/src/core/data/remote/models/requests/ownerbook_images_request.dart';
import 'package:back_officemape/src/core/data/remote/models/responses/owner_book_image_response.dart';
import 'package:back_officemape/src/core/data/remote/services/common_service.dart';
import 'package:back_officemape/src/features/owner_book/update/models/owner_book_image.dart';

class OwnerBookStatusRepository with BaseRepository {
  final CommonService _api;

  OwnerBookStatusRepository(this._api);

  Future<DataResponse<String?>> updateOBStatus({
    required int contractId,
    required int assetId,
    required OBstatus status,
    required DateTime? expiryDate,
    required ObCheckResult checkResult,
    String? plateNo,
    String? merchantPhoneNo,
    String? geoLatitude,
    String? geoLongitude,
    String? geoAddress,
    String? remark,
  }) async {
    return handleRequestApi(handleDataRequest: () {
      final request = OwnerbookStatusRequest(
        ownerBookStatus: status.name,
        ownerBookExpiryDate: expiryDate,
        plateNo: plateNo,
        merchantPhoneNumber: merchantPhoneNo,
        journalRemark: remark,
        checkResult: checkResult.name,
      );
      AppLogger.d('OwnerbookStatusRequest $request');
      return _api.updateOwnerBookStatus(contractId, assetId, request);
    }, handleDataResponse: (MessageResponse res) {
      return res.message ?? res.messages;
    });
  }

  Future<DataResponse<OwnerBookImage>> updateOBImages({
    required int contractId,
    required int assetId,
    File? imageFront,
    File? imageBack,
  }) async {
    return handleRequestApi(handleDataRequest: () {
      final request = OwnerbookImagesRequest(
        fileOBData1: imageFront != null
            ? base64Encode(imageFront.readAsBytesSync())
            : '',
        fileOBData2:
            imageBack != null ? base64Encode(imageBack.readAsBytesSync()) : '',
      );
      return _api.updateOwnerBookImages(contractId, assetId, request);
    }, handleDataResponse: (ApiResponse<OwnerBookImageResponse> res) {
      return res.data.toDomainModel(msg: res.message ?? res.messages);
    });
  }

  Future<DataResponse<void>> uploadSignature({
    required int contractId,
    required SignatureType type,
    required String data,
  }) async {
    return handleRequestApi(
        handleDataRequest: () {
          final request = SignatureParam(
            type: type.name,
            data: data,
          );
          return _api.uploadSignature(contractId, request);
        },
        handleDataResponse: (_) {});
  }

  Future<DataResponse<SignatureImageModel>> getSignatures({
    required int contractId,
  }) async {
    return handleRequestApi(
        handleDataRequest: () => _api.getSignatures(contractId),
        handleDataResponse: (ApiResponse<SignaturesResponse> res) {
          return res.data.toDomainModel(contractId);
        });
  }

  Future<DataResponse<String>> sendObTransferFormLink({
    required int contractId,
  }) async {
    return handleRequestApi(
        handleDataRequest: () => _api.sendObTransferFormLink(contractId),
        handleDataResponse: (ApiResponse res) {
          return res.data;
        });
  }
}
