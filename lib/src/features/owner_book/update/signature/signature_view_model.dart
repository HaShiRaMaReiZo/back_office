import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/repositories/owner_book_status_repository.dart';
import 'package:back_officemape/src/features/owner_book/update/signature/models/signature_data_state.dart';
import 'package:back_officemape/src/features/owner_book/update/signature/models/signature_submit_state.dart';
import 'package:flutter/material.dart';

class SignatureViewModel extends ChangeNotifier {
  final OwnerBookStatusRepository repo;
  SignatureDataState dataState = const SignatureDataState.idle(signature: null);
  SignatureSubmitState submitState = const SignatureSubmitState.idle();

  SignatureDataStateIdle? get data =>
      dataState.mapOrNull(idle: (value) => value);

  String? lslSignaturePath;
  String? merchantSignaturePath;
  String? obformLink;

  bool get enableNextButton =>
      !(lslSignaturePath.isNullOrEmpty || merchantSignaturePath.isNullOrEmpty);

  SignatureViewModel(this.repo, {required int contractId}) {
    _init(contractId);
  }

  Future<void> _init(contractId) async {
    _setDataState(SignatureDataState.busy());
    Future.wait([repo.getSignatures(contractId: contractId)])
        .then((values) => {
              values[0].when(
                  success: (response) {
                    _setDataState(SignatureDataState.idle(signature: response));
                    lslSignaturePath = data?.signature?.lslSignaturePath;
                    merchantSignaturePath =
                        data?.signature?.merchantSignaturePath;
                  },
                  failed: (message, error) =>
                      _setDataState(SignatureDataState.error(message)))
            })
        .catchError((e) {
      _setDataState(SignatureDataState.error(e.toString()));
      AppLogger.e("failed to get signatures", e);
    });
  }

  Future<void> submit(int id, SignatureType type, String data) async {
    _setSubmitState(SignatureSubmitState.busy());
    repo.uploadSignature(contractId: id, type: type, data: data).then((res) async {
      res.when(
          success: (response) => _setSubmitState(SignatureSubmitState.success(
              '${type.getName()} signature is updated.')),
          failed: (message, error) =>
              _setSubmitState(SignatureSubmitState.error(message)));
              await _init(id);
    }).catchError((e) {
      _setSubmitState(SignatureSubmitState.error(e.toString()));
      AppLogger.e("failed to upload signatures", e);
    });
  }

  void _setDataState(value) {
    dataState = value;
    notifyListeners();
  }

  void _setSubmitState(value) {
    submitState = value;
    notifyListeners();
  }

  void onSignatureChanged(String path, {bool isMerchnat = true}) {
    isMerchnat ? merchantSignaturePath = path : lslSignaturePath = path;
    notifyListeners();
  }

  void clear() {
    _setSubmitState(SignatureSubmitState.idle());
  }
}
