import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/repositories/owner_book_status_repository.dart';
import 'package:flutter/material.dart';
import 'models/transfer_form_data_state.dart';

class SendLinkViewModel extends ChangeNotifier {
  final OwnerBookStatusRepository repo;

  TransferFormDataState dataState =
      const TransferFormDataState.idle(formLink: '');

  TransferFormDataStateIdle? get data =>
      dataState.mapOrNull(idle: (value) => value);

  SendLinkViewModel(this.repo, {required int contractId}) {
    sendLink(contractId);
  }

  Future<void> sendLink(int contractId) async {
    _setDataState(const TransferFormDataState.busy());
    repo
        .sendObTransferFormLink(contractId: contractId)
        .then((res) => {
              res.when(
                  success: (link) =>
                      _setDataState(TransferFormDataState.idle(formLink: link)),
                  failed: (msg, error) =>
                      _setDataState(TransferFormDataState.error(msg)))
            })
        .catchError((e) {
      _setDataState(TransferFormDataState.error(e.toString()));
      AppLogger.e("failed to send OB TransferForm", e);
    });
  }

  void _setDataState(value) {
    dataState = value;
    notifyListeners();
  }

  void clear() {
    _setDataState(TransferFormDataState.idle());
  }
}
