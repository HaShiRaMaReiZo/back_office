import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/routes/app_router.dart';
import 'package:back_officemape/src/features/owner_book/confirmation/ob_confirmation_view_model.dart';
import 'package:back_officemape/src/features/owner_book/confirmation/widget/list_builder.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/features.dart';

class ObConfirmationScreen extends StatefulWidget {
  const ObConfirmationScreen({super.key});

  static create() {
    return ChangeNotifierProvider(
      create: (context) => ObConfirmationViewModel(context.read())..loadData(),
      child: ObConfirmationScreen(),
    );
  }

  @override
  State<ObConfirmationScreen> createState() => _ObConfirmationScreenState();
}

class _ObConfirmationScreenState extends State<ObConfirmationScreen> {
  Future<bool> _onBack() async {
    return await context.showConfirmDialog(
        icon: const Icon(Icons.info),
        message: context.tr.applicationBackMessage,
        confirmText: context.tr.actionBack);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ObConfirmationViewModel>(builder: (context, vm, child) {
      Future.delayed(Duration.zero, () {
        vm.submitState.maybeWhen(
          failed: (msg, err) => context.showErrorDialog(
            err.errorMessage(context, msg),
            onClosePressed: vm.clearSubmitState,
          ),
          success: (msg) {
            context.showMessageDialog(
              message: msg ?? 'Successfully confirmed owner book journals.',
              onClosePressed: vm.clearSubmitState,
            );
          },
          orElse: () {},
        );
      });
      return
          // WillPopScope(
          //   onWillPop: _onBack,
          //   child:
          WorkLayout(
        isBusy: vm.isLoading,
        appBar: simpleToolBar(
            title: context.tr.obStatusConfirmationTitle,
            icon: Icons.save_alt,
            onIconClicked: () {
              vm.enableSubmitButton
                  ? context.showConfirmDialog(
                      message:
                          'Are you sure you want to confirm all the selected updating status as CORRECT?',
                      title: 'Owner Book Status',
                      onConfirmPressed: vm.submit,
                    )
                  : context.showErrorDialog(
                      'There is no selected journal to confirm. Please choose at least one. ',
                      onClosePressed: vm.clearSubmitState);
            }),
        child: Padding(
          padding: kPadding12,
          child: Column(
            children: [
              Expanded(
                child: ListBuilder(
                  selectedList: vm.data?.journals ?? [],
                  onToggled: vm.onCheckChanged,
                  onEditClicked: (int id) => goToUpdateOwnerBook(context, id),
                ),
              ),
              RecordNumerBottomBar(number: vm.data?.journals.length ?? 0),
              CopyrightNotice(),
            ],
          ),
        ),
        //  ),
      );
    });
  }
}

void goToUpdateOwnerBook(BuildContext context, int contractId) {
  Navigator.push(
    context,
    MaterialPageRoute(
        builder: (context) => UpdateOwnerBookScreen(
              initialContractId: contractId,
              selectedAction: 'confirm',
              //   screenName: 'confirmation',
            ),
        settings: RouteSettings(name: OwnerBookFunction.root)),
  );
}
