import 'package:back_officemape/src/core/data/repositories/owner_book_journals_repository.dart';
import 'package:back_officemape/src/features/owner_book/confirmation/models/ob_confirm_data_state.dart';
import 'package:back_officemape/src/features/owner_book/confirmation/models/ob_confirm_submit_state.dart';
import 'package:flutter/material.dart';

class ObConfirmationViewModel extends ChangeNotifier {
  final OwnerBookJournalsRepository repo;
  ObConfirmationViewModel(this.repo);

  ObConfirmDataState dataState = const ObConfirmDataStateIdle();
  ObConfirmSubmitState submitState = const ObConfirmSubmitStateIdle();

  ObConfirmDataStateIdle? get data =>
      dataState.mapOrNull(idle: (value) => value);

  bool get isLoading =>
      (dataState is ObConfirmDataStateLoading) ||
      (submitState is ObConfirmSubmitStateLoading);

  bool get enableSubmitButton =>
      data?.journals.any((element) => element.isChecked == true) ?? false;

  _setDataState(value) {
    dataState = value;
    notifyListeners();
  }

  _setSubmitState(value) {
    submitState = value;
    notifyListeners();
  }

  loadData() async {
    _setDataState(const ObConfirmDataStateLoading());
    final result = await repo.getPendingOBJournals();
    final newState = result.when(
        success: (data) => ObConfirmDataState.idle(journals: data),
        failed: (msg, err) => ObConfirmDataState.failed(msg, error: err));

    _setDataState(newState);
  }

  submit() async {
    if (data == null || data?.journals == null) return;

    // GET  journalId list of checked journals
    final filteredJournals = data!.journals
        .where((content) => content.isChecked == true)
        .map((content) => content.journalId)
        .toList();

    if (filteredJournals.isEmpty) return;

    _setSubmitState(const ObConfirmSubmitStateLoading());
    final result = await repo.confirm(journalIds: filteredJournals.join(','));
    final newState = result.when(
        success: (data) => ObConfirmSubmitState.success(data),
        failed: (msg, err) => ObConfirmSubmitState.failed(msg, error: err));
    _setSubmitState(newState);
  }

  void onCheckChanged(int index) {
    if (data != null && data!.journals.isNotEmpty) {
      var dataList =
          List.of(data!.journals); // to modify the current journals list
      dataList[index] = dataList[index].checkedStateChanged();
      _setDataState(ObConfirmDataState.idle(journals: dataList));
    }
  }

  void clearSubmitState() {
    _setSubmitState(const ObConfirmSubmitStateIdle());
  }
}
