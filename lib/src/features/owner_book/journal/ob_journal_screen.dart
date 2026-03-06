import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/routes/app_router.dart';
import 'package:back_officemape/src/features/owner_book/journal/models/ob_journal_data_state.dart';
import 'package:back_officemape/src/features/owner_book/journal/ob_journal_view_model.dart';
import 'package:back_officemape/src/features/owner_book/journal/widget/date_time_status_dialog.dart';
import 'package:back_officemape/src/features/owner_book/journal/widget/list_builder.dart';
import 'package:back_officemape/src/features/owner_book/update/update_owner_book_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

class ObJournalScreen extends StatelessWidget {
  static create() {
    return ChangeNotifierProvider<ObJournalViewModel>(
        create: (context) => ObJournalViewModel(context.read())..loadData(),
        child: ObJournalScreen());
  }

  goToUpdateOwnerBook(BuildContext context, int contractId) {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => UpdateOwnerBookScreen(
                  initialContractId: contractId,
                  selectedAction: "update",
                  // screenName: 'journal',
                ),
            settings: RouteSettings(name: OwnerBookFunction.root)),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ObJournalViewModel>(
      builder: (_, vm, __) {
        // Handle DataState
        Future.delayed(Duration.zero, () {
          vm.dataState.maybeWhen(
            failed: (message, err) => context.showErrorDialog(
                err.errorMessage(context, message), onClosePressed: () {
              vm.clearDataState();
              Navigator.pop(context);
            }),
            orElse: () {},
          );
        });
        return WorkLayout(
          appBar: simpleToolBar(
              title: context.tr.obStatusJournalTitle,
              onIconClicked: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors
                      .transparent, // <--- set background color to transparent
                  builder: (context) => DateTimeStatusDialog(
                    onSearch: (sDate, eDate, checkResult) => vm.loadData(
                      startDate: sDate,
                      endDate: eDate,
                      checkResult: checkResult,
                    ),
                    onClear: () {},
                  ),
                );
              }),
          isBusy: vm.dataState is ObJournalDataStateLoading,
          child: Padding(
            padding: kPadding12,
            child: Column(
              children: [
                Expanded(
                  child: RefreshIndicator(
                    child: ListBuilder(
                      data: vm.data?.journals ?? [],
                      onButtonTapped: (int id) =>
                          goToUpdateOwnerBook(context, id),
                    ),
                    onRefresh: () => vm.loadData(),
                  ),
                ),
                RecordNumerBottomBar(number: vm.data?.journals.length ?? 0),
                CopyrightNotice(),
              ],
            ),
          ),
        );
      },
    );
  }
}
