import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/repositories/owner_book_journals_repository.dart';
import 'package:back_officemape/src/features/owner_book/journal/models/ob_journal_data_state.dart';
import 'package:flutter/material.dart';

class ObJournalViewModel extends ChangeNotifier {
  final OwnerBookJournalsRepository repo;
  ObJournalViewModel(this.repo);

  ObJournalDataState dataState = const ObJournalDataStateIdle();

  ObJournalDataStateIdle? get data =>
      dataState.mapOrNull(idle: (value) => value);

  _emit(value) {
    dataState = value;
    notifyListeners();
  }

  loadData({
    DateTime? startDate,
    DateTime? endDate,
    ObCheckResult? checkResult,
  }) async {
    _emit(ObJournalDataState.loading());
    final res = await repo.getOBJournals(
      startDate: startDate,
      endDate: endDate,
      checkResult: checkResult,
    );
    final newState = res.when(
        success: (data) => ObJournalDataState.idle(journals: data),
        failed: (msg, err) => ObJournalDataState.failed(msg, error: err));
    _emit(newState);
  }

  void clearDataState() {
    _emit(const ObJournalDataStateIdle());
  }
}
