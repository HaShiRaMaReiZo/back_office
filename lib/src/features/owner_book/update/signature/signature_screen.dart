import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/features.dart';
import 'package:back_officemape/src/features/owner_book/update/signature/signature_view_model.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/signature_data_state.dart';
import 'models/signature_submit_state.dart';

class SignatureScreen extends StatefulWidget {
  static const routeName = "/signature";
  const SignatureScreen(
      {Key? key, required this.contractId, required this.phoneNo})
      : super(key: key);

  final int contractId;
  final String phoneNo;

  @override
  SignatureScreenState createState() => SignatureScreenState();
}

class SignatureScreenState extends State<SignatureScreen> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SignatureViewModel>(
      create: (context) => SignatureViewModel(
        context.read(),
        contractId: widget.contractId,
      ),
      child: Consumer<SignatureViewModel>(builder: (context, vm, child) {
        Future.delayed(Duration.zero, () {
          vm.submitState.maybeWhen(
            error: (msg) =>
                context.showErrorDialog(msg, onClosePressed: vm.clear),
            success: (msg) => msg??'Successfully upload signature.'.showInfoSnackBar(context),
            // context.showMessageDialog(
            //     message: msg ?? 'Successfully upload signature.',
            //     onClosePressed: vm.clear),
            orElse: () {},
          );
        });
        return WorkLayout(
            isBusy: vm.dataState is SignatureDataStateBusy ||
                vm.submitState is SignatureSubmitStateBusy,
            appBar: simpleToolBar(title: 'Signature'),
            child: _signatureView(context, vm));
      }),
    );
  }

  Widget _signatureView(BuildContext context, SignatureViewModel vm) {
    return Padding(
      padding: kPadding16,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SignatureCard(
                    onConfirm: (value) async {
                      vm.submit(widget.contractId, SignatureType.staff, value);

                      //_onLslConfirmSignature(signature: value);
                    },
                    fileTitle: SignatureType.staff.getName(),
                    fileUrl: vm.lslSignaturePath,
                  ),
                  kSpaceVertical32,
                  SignatureCard(
                    onConfirm: (value) async {
                      vm.submit(
                          widget.contractId, SignatureType.merchant, value);
                      // _onMerchantConfirmSignature(signature: value);
                    },
                    fileTitle: SignatureType.merchant.getName(),
                    fileUrl: vm.merchantSignaturePath,
                  ),
                ],
              ),
            ),
          ),
          NavigateButtonBar(
            showOnNull: true,
            onBack: () => Navigator.of(context).pop(),
            onNext: vm.enableNextButton ? () => goToSendLink(context) : null,
          ),
          CopyrightNotice(),
        ],
      ),
    );
  }

  // Future<void> _getSignatureImage(int contractId) async {
  //   setState(() {
  //     _isLoading = true;
  //   });

  //   try {
  //     await Provider.of<SignatureProvider>(context, listen: false)
  //         .getSignatures(contractId)
  //         .then((value) => {
  //               setState(() {
  //                 final signatures =
  //                     Provider.of<SignatureProvider>(context, listen: false)
  //                         .signatures;
  //                 _lslSignaturePath = signatures.lslSignaturePath;
  //                 _merchantSignaturePath = signatures.merchantSignaturePath;
  //               })
  //             });
  //   } catch (error) {
  //     context.showErrorDialog(error.toString());
  //   }
  //   setState(() {
  //     _isLoading = false;
  //   });
  // }

  // void _onMerchantConfirmSignature({String? signature}) async {
  //   if (signature.isNullOrEmpty) return;
  //   setState(() {
  //     _isLoading = true;
  //   });
  //   try {
  //     final params = SignatureParam(
  //       data: signature!,
  //       type: SignatureType.merchant.getType(),
  //     );

  //     await Provider.of<SignatureProvider>(context, listen: false)
  //         .uploadSignature(widget.contractId.toString(), params)
  //         .then((value) async {
  //       await _getSignatureImage(widget.contractId!);
  //     });

  //     'Merchant signature is updated successfully'.showInfoSnackBar(context);
  //   } catch (error) {
  //     context.showErrorDialog(error.toString());
  //   }
  //   setState(() {
  //     _isLoading = false;
  //   });
  // }

  // Future<void> _onLslConfirmSignature({String? signature}) async {
  //   if (signature.isNullOrEmpty) return;

  //   setState(() {
  //     _isLoading = true;
  //   });

  //   try {
  //     final params = SignatureParam(
  //       data: signature!,
  //       type: SignatureType.localSalesLeader.getType(),
  //     );
  //     await Provider.of<SignatureProvider>(context, listen: false)
  //         .uploadSignature(widget.contractId.toString(), params)
  //         .then((value) async {
  //       await _getSignatureImage(widget.contractId!);
  //     });

  //     'LSL signature is updated successfully'.showInfoSnackBar(context);
  //   } catch (error) {
  //     context.showErrorDialog(error.toString());
  //   }
  //   setState(() {
  //     _isLoading = false;
  //   });
  // }

  void goToSendLink(BuildContext context) async {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SendLinkScreen(
          contractId: widget.contractId,
          phoneNo: widget.phoneNo,
        ),
      ),
    );
  }
}
