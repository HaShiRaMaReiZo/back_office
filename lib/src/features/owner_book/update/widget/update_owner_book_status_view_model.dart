import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/repositories/owner_book_status_repository.dart';
import 'package:back_officemape/src/features/owner_book/update/models/owner_book_update_state.dart';
import 'package:flutter/foundation.dart';

class UpdateOwnerBookStatusViewModel extends ChangeNotifier {
  final OwnerBookStatusRepository repo;
  ObCheckResult? checkResult;
  OwnerBookData? data;
  UpdateOwnerBookStatusViewModel(
    this.repo, {
    required this.data,
    required String action,
  }) {
    this.preStatus = this.data?.status;
    this.checkResult =
        action == 'update' ? ObCheckResult.pending : ObCheckResult.edited;
  }

  OBstatus? preStatus;
  OwnerBookUpdateState submitState = const OwnerBookUpdateState.idle();

  bool get isLoading =>
      submitState.maybeWhen(orElse: () => false, busy: () => true);

  /// Merchant 's phone number is not needed to fill for BO-to-Customer flow
  /// no need to upload LSL/CSO/Merchnat Signatures and send OB transfer form
  bool get onNextStep => ((data != null && data?.status == OBstatus.pending) ||
      preStatus == OBstatus.pending);

  Future<void> updateStatus({
    String? geoLatitude,
    String? geoLongitude,
    String? geoAddress,
  }) async {
    if (data == null || checkResult == null) return;
    _setSubmitState(const OwnerBookUpdateState.busy());
    repo
        .updateOBStatus(
          contractId: data!.contractId,
          assetId: data!.assetId,
          status: data!.status,
          expiryDate: data!.expiryDate,
          plateNo: data!.plateNo,
          merchantPhoneNo: data!.merchantPhoneNo,
          remark: data!.remark,
          checkResult: checkResult!,
          geoLatitude: geoLatitude,
          geoLongitude: geoLongitude,
          geoAddress: geoAddress,
        )
        .then((res) => {
              res.when(
                  success: (msg) =>
                      _setSubmitState(OwnerBookUpdateState.success(msg)),
                  failed: (msg, error) =>
                      _setSubmitState(OwnerBookUpdateState.error(msg)))
            })
        .catchError((e) {
      _setSubmitState(OwnerBookUpdateState.error(e.toString()));
      AppLogger.e("failed to update OB Status", e);
    });
  }

  void _setSubmitState(value) {
    submitState = value;
    notifyListeners();
  }

  void onDataStateChanged({
    String? plate,
    OBstatus? status,
    DateTime? date,
    String? phone,
    String? msg,
  }) {
    if (data == null) return;
    final current = data!;
    final newData = OwnerBookData(
      contractId: current.contractId,
      assetId: current.assetId,
      isReceived: current.isReceived,
      plateNo: plate ?? current.plateNo,
      status: status ?? current.status,
      expiryDate: date ?? current.expiryDate,
      merchantPhoneNo: phone ?? current.merchantPhoneNo,
      remark: msg ?? current.remark,
    );
    data = newData;
    notifyListeners();
  }

  void clear() {
    _setSubmitState(OwnerBookUpdateState.idle());
  }
}
