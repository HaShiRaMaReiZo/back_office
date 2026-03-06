import 'package:back_officemape/src/core/base/base_repository.dart';
import 'package:back_officemape/src/core/base/data_response.dart';
import 'package:back_officemape/src/core/data/local/prefs_store.dart';
import 'package:back_officemape/src/core/data/remote/services/common_service.dart';
import 'package:back_officemape/src/core/models/auth/account_info.dart';

class AppLoginJounralRepository with BaseRepository {
  final PrefsStore _prefsStore;
  final CommonService _api;

  AppLoginJounralRepository(this._api, this._prefsStore);

  AccountInfo? get accountInfo {
    var response = _prefsStore.accountInfo;
    if (response == null) return null;
    return AccountInfo.fromResponse(response);
  }

  Future<DataResponse<void>> addLoginJournal({
    String? qrCodeNo,
    String? contractNo,
    String? customerName,
    String? engineNo,
    String? chassisNo,
  }) async {
    return handleRequestApi(
        handleDataRequest: () {

          // final request = AppLoginJournalRequest(
          //     qrCodeNo: qrCodeNo,
          //     contractNo: contractNo,
          //     customerName: customerName,
          //     engineNo: engineNo,
          //     chassisNo: chassisNo);
          // return _api.getSearchedContracts(request);
        },
        handleDataResponse: (_) {});
  }

/*
  Future<void> addNewJournal(Map<String, dynamic> journalData) async {
    final url = EnvConfig.baseUrl + '/system/apploginjournal';
    if (accessToken != '') {
      try {
        await http
            .post(
          Uri.parse(url),
          headers: {
            HttpHeaders.contentTypeHeader: 'application/json',
            HttpHeaders.acceptHeader: 'application/json',
            HttpHeaders.authorizationHeader: 'Bearer $accessToken'
          },
          body: json.encode(journalData),
        )
            .then((http.Response response) {
          Map<String, dynamic> _response =
              json.decode(response.body) as Map<String, dynamic>;
          AppLogger.i('apploginjournal response $_response');
        });
      } catch (error) {
       // AppLogger.e("apploginjournal error", error);
        throw (HttpException(error.toString()));
      }
    }
  }
*/

}
