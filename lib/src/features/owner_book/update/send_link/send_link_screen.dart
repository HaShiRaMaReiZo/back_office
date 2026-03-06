import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/routes/app_router.dart';
import 'package:back_officemape/src/features/features.dart';
import 'package:back_officemape/src/features/owner_book/update/send_link/models/transfer_form_data_state.dart';
import 'package:back_officemape/src/features/owner_book/update/send_link/send_link_view_model.dart';
import 'package:back_officemape/src/features/owner_book/update/send_link/widget/view_contract_details_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SendLinkScreen extends StatelessWidget {
  const SendLinkScreen({
    super.key,
    required this.contractId,
    required this.phoneNo,
  });

  final int contractId;
  final String phoneNo;

  Future<bool> _onBack(BuildContext context) async {
    Navigator.popUntil(
      context,
      ModalRoute.withName(OwnerBookFunction.root),
    );

    // Navigator.of(context).pushNamedAndRemoveUntil(
    //     MainMenuTab.ownerBookUpdate, (Route<dynamic> route) => false);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => _onBack(context),
      child: ChangeNotifierProvider<SendLinkViewModel>(
        create: (context) => SendLinkViewModel(
          context.read(),
          contractId: contractId,
        ),
        child: Consumer<SendLinkViewModel>(builder: (context, vm, child) {
          Future.delayed(Duration.zero, () {
            vm.dataState.maybeWhen(
              error: (msg, err) {
                context.showErrorDialog(
                  err.errorMessage(context, msg),
                  onClosePressed: vm.clear,
                );
              },
              orElse: () {},
            );
          });
          return WorkLayout(
            isBusy: vm.dataState is TransferFormDataStateBusy,
            appBar: simpleToolBar(title: 'Send Link'),
            child: _obTransferFormView(context, vm),
            showFloatingButton: true,
            floatPosition: FloatingActionButtonLocation.startFloat,
            floatText: 'Done',
            floatAction: () {
              _onBack(context);
            },
          );
        }),
      ),
    );
  }

  Widget _obTransferFormView(BuildContext context, SendLinkViewModel vm) {
    return Padding(
      padding: kPadding16,
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SendLinkMessageView(
                    link: vm.data?.formLink ?? '',
                    phoneNo: phoneNo,
                    onSendLink: () => vm.sendLink(contractId),
                  ),
                  kSpaceVertical16,
                  ViewContractDetailsButton(link: vm.data?.formLink ?? ''),
                ],
              ),
            ),
          ),
          CopyrightNotice(),
        ],
      ),
    );
  }
}
