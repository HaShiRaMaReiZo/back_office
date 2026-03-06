import 'package:back_officemape/src/core/base/base_repository.dart';
import 'package:back_officemape/src/core/base/data_response.dart';
import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/data/remote/models/api_response.dart';
import 'package:back_officemape/src/core/data/remote/models/requests/contract_search_param.dart';
import 'package:back_officemape/src/core/data/remote/services/common_service.dart';

class ContractRepository with BaseRepository {
  final CommonService _api;

  ContractRepository(this._api);

  Future<DataResponse<List<ContractInfoResponse>>> searchContracts({
    String? qrCodeNo,
    String? contractNo,
    String? customerName,
    String? engineNo,
    String? chassisNo,
  }) async {
    return handleRequestApi(handleDataRequest: () {
      final request = ContractSearchParam(
          qrCodeNo: qrCodeNo,
          contractNo: contractNo,
          customerName: customerName,
          engineNo: engineNo,
          chassisNo: chassisNo);
      return _api.getSearchedContracts(request);
    }, handleDataResponse: (ApiResponse<List<ContractInfoResponse>> res) {
      return res.data;
    });
  }

  Future<DataResponse<ContractInfoResponse>> getContractInfo({
    required int contractId,
    int contractSequence = 0,
  }) async {
    return handleRequestApi(
        handleDataRequest: () =>
            _api.getContractInfo(contractId, contractSequence),
        handleDataResponse: (ApiResponse<ContractInfoResponse?> res) {
          if (res.data == null) {
            throw AppError(AppErrorType.emptyContractInfo,
                data: contractId.toString());
          }
          return res.data!;
        });
  }
}
