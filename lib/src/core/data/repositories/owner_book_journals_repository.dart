import 'package:back_officemape/src/core/base/base_repository.dart';
import 'package:back_officemape/src/core/base/data_response.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/remote/models/api_response.dart';
import 'package:back_officemape/src/core/data/remote/services/common_service.dart';


class OwnerBookJournalsRepository with BaseRepository {
  final CommonService _api;

  OwnerBookJournalsRepository(this._api);

  Future<DataResponse<String?>> confirm({
    required String journalIds,
  }) async {
    return handleRequestApi(
        handleDataRequest: () => _api.confirmOwnerBookStatus(
            ObJournalConfirmRequest(journalIds: journalIds)),
        handleDataResponse: (ApiResponse res) { return res.messages;});
  }

  Future<DataResponse<List<OwnerbookJournal>>>
      getPendingOBJournals() async {
    return handleRequestApi(
        handleDataRequest: () => _api.getPendingOwnerBookJournals(),
        handleDataResponse: (ApiResponse<List<OwnerBookJournalResponse>> res) {
          AppLogger.d('PendingOBJournals : ${res.data.length}');
          AppLogger.d('PendingOBJournals : ${res.data.map((it) => it.toDomainModel()).toList()}');
          return res.data.map((it) => it.toDomainModel()).toList();
        });
  }

  Future<DataResponse<List<OwnerbookJournal>>> getOBJournals({
    DateTime? startDate,
    DateTime? endDate,
    ObCheckResult? checkResult,
  }) async {
    return handleRequestApi(handleDataRequest: () {
      final request = ObJournalConditionRequest(
        fromDate: startDate?? DateTime.now() ,
        toDate: endDate?? DateTime.now() ,
        checkResult: checkResult?.name ?? ObCheckResult.pending.name ,
      );
      return _api.getOwnerbookJournals(request);
    }, handleDataResponse: (ApiResponse<List<OwnerBookJournalResponse>> res) {
      return res.data.map((it) => it.toDomainModel()).toList();
    });
  }
}
