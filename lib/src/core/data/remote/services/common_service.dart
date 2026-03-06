import 'package:back_officemape/src/core/data/remote/api_client.dart';
import 'package:back_officemape/src/core/data/remote/models/api_response.dart';
import 'package:back_officemape/src/core/data/remote/models/requests/app_login_journal_request.dart';
import 'package:back_officemape/src/core/data/remote/models/requests/contract_search_param.dart';
import 'package:back_officemape/src/core/data/remote/models/requests/ownerbook_images_request.dart';
import 'package:back_officemape/src/core/data/remote/models/responses/owner_book_image_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'common_service.g.dart';

@RestApi()
abstract class CommonService {
  factory CommonService() => _CommonService(ApiClient.client);

  @POST('/contract/contract/get_searched_contracts_for_bo_app')
  Future<ApiResponse<List<ContractInfoResponse>>> getSearchedContracts(
    @Body() ContractSearchParam body,
  );

  @GET(
      '/contract/contract/{contractId}/sequence/{contractSequence}/get_contract_info_for_bo_app')
  Future<ApiResponse<ContractInfoResponse?>> getContractInfo(
    @Path('contractId') int contractId,
    @Path('contractSequence') int contractSequence,
  );

  @POST('/contract/{contractId}/asset/{assetId}/update_ob_status')
  Future<MessageResponse> updateOwnerBookStatus(
    @Path('contractId') int contractId,
    @Path('assetId') int assetId,
    @Body() OwnerbookStatusRequest body,
  );

  @POST('/contract/{contractId}/ob-transfer/upload-signature')
  Future<ApiResponse> uploadSignature(
    @Path('contractId') int contractId,
    @Body() SignatureParam body,
  );

  @GET('/contract/{contractId}/ob-transfer/signatures')
  Future<ApiResponse<SignaturesResponse>> getSignatures(
    @Path('contractId') int contractId,
  );

  @POST('/contract/{contractId}/send-ob-transfer-form-link')
  Future<ApiResponse> sendObTransferFormLink(
    @Path('contractId') int contractId,
  );

  @POST('/contract/{contractId}/asset/{assetId}/update_ob_images')
  Future<ApiResponse<OwnerBookImageResponse>> updateOwnerBookImages(
    @Path('contractId') int contractId,
    @Path('assetId') int assetId,
    @Body() OwnerbookImagesRequest body,
  );

  @POST('/contract/{contractId}/asset/{assetId}/delete_ob_image')
  Future<ApiResponse> deleteOwnerBookImages(
    @Path('contractId') int contractId,
    @Path('assetId') int assetId,
  ); //  Map<String, dynamic> data = {"obNo": obNo};

  @POST('/contract/journalobstatusupdate/confirm-ob-status')
  Future<ApiResponse> confirmOwnerBookStatus(
    @Body() ObJournalConfirmRequest body,
  );

  // TODO : update with pagination support
  @GET('/contract/journalobstatusupdate/get-pending-journals')
  Future<ApiResponse<List<OwnerBookJournalResponse>>>
      getPendingOwnerBookJournals();

  @GET(
      '/contract/journalobstatusupdate/get-journals/from/{fromDate}/to/{toDate}')
  Future<ApiResponse<List<OwnerBookJournalResponse>>>
      getPendingOwnerBookJournalsByDateRange(
    @Path('fromDate') String contractId,
    @Path('toDate') String assetId,
  );

  @POST('/contract/journalobstatusupdate/get-obstatus-update-journals')
  Future<ApiResponse<List<OwnerBookJournalResponse>>> getOwnerbookJournals(
    @Body() ObJournalConditionRequest body,
  );

  @POST('/contract/journalobstatusupdate/confirm-ob-status')
  Future<ApiResponse<MessageResponse>> addLoginJournal(
    @Body() AppLoginJournalRequest body,
  );
}
