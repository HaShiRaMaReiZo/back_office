import 'dart:io';
import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/repositories/contract_repository.dart';
import 'package:back_officemape/src/core/data/repositories/owner_book_status_repository.dart';
import 'package:back_officemape/src/features/owner_book/update/models/owner_book_data_state.dart';
import 'package:back_officemape/src/features/owner_book/update/models/owner_book_update_state.dart';
import 'package:flutter/material.dart';

class UpdateOwnerBookViewModel extends ChangeNotifier {
  final OwnerBookStatusRepository repo;
  final ContractRepository contractRepo;
  final int contractId;
  UpdateOwnerBookViewModel(this.repo,
      {required this.contractRepo, required this.contractId}) {
    Future.wait([getData()]);
  }

  OwnerBookDataState dataState = const OwnerBookDataState.idle(contract: null);
  OwnerBookUpdateState submitState = const OwnerBookUpdateState.idle();

  OwnerBookDataStateIdle? get data =>
      dataState.mapOrNull(idle: (value) => value);

  bool get isLoading =>
      dataState.maybeWhen(orElse: () => false, busy: () => true) ||
      submitState.maybeWhen(orElse: () => false, busy: () => true);

  /// Merchant 's phone number is not needed to fill for BO-to-Customer flow
  /// no need to upload LSL/CSO/Merchnat Signatures and send OB transfer form
  bool get onNextStep => (data?.contract?.ownerBookStatus == OBstatus.pending ||
      obstatus == OBstatus.pending);

  OBstatus obstatus = OBstatus.pending;
  DateTime expiryDate = DateTime.now();
  String? plateNo, phoneNo, remark;

  File? imageFront, imageBack;
  bool get enableImageUpload => imageFront != null || imageBack != null;

  Future<void> getData() async {
    _setDataState(const OwnerBookDataState.busy());
    contractRepo
        .getContractInfo(contractId: contractId)
        .then((res) => {
              res.when(
                  success: (response) {
                    _setDataState(OwnerBookDataState.idle(contract: response));
                  },
                  failed: (msg, error) =>
                      _setDataState(OwnerBookDataState.error(msg, err: error)))
            })
        .catchError((e) {
      _setDataState(OwnerBookDataState.error(e.toString()));
      AppLogger.e("failed to get contractInfo $contractId", e);
    });
  }

  Future<void> uploadImages() async {
    if (data?.contract == null) return;
    _setSubmitState(const OwnerBookUpdateState.busy());
    repo
        .updateOBImages(
          contractId: data!.contract!.contractId,
          assetId: data!.contract!.assetId,
          imageFront: imageFront,
          imageBack: imageBack,
        )
        .then((res) => {
              res.when(
                  success: (dt) {
                    _setSubmitState(OwnerBookUpdateState.success(dt.message ??
                        'OB Images of contract ${data!.contract!.contractNo} is successfully updated'));


                    _setDataState(OwnerBookDataState.idle(
                        contract: data!.contract!.copyWith(
                            ownerBookPathPage1: dt.image1,
                            ownerBookPathPage2: dt.image2)));
                  },
                  failed: (msg, error) =>
                      _setSubmitState(OwnerBookUpdateState.error(msg)))
            })
        .catchError((e) {
      _setSubmitState(OwnerBookUpdateState.error(e.toString()));
      AppLogger.e("failed to upload OB Images", e);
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

  onObStatusSelected(OBstatus status) {
    obstatus = status;
    notifyListeners();
  }

  onExpiryDatePicked(DateTime? date) {
    if (date != null) expiryDate = date;
    notifyListeners();
  }

  onPlateNoUpdated(String plate) {
    plateNo = plate;
    notifyListeners();
  }

  onPhoneNoUpdated(String phone) {
    phoneNo = phone;
    notifyListeners();
  }

  onRemarkUpdated(String text) {
    remark = text;
    notifyListeners();
  }

  onImagePicked(File img, {bool isFront = true}) {
    isFront ? imageFront = img : imageBack = img;
    AppLogger.i('OB Page  savedImageInfo: ${img.toString()}');
    notifyListeners();
  }

  void clear() {
    imageFront = null;
    imageBack = null;
    // _setDataState(OwnerBookDataState.idle(contract: null));
    _setSubmitState(OwnerBookUpdateState.idle());
  }
}
