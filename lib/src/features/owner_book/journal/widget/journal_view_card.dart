import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class JournalViewCard extends StatelessWidget {
  const JournalViewCard(this.data, this.onButtonTapped, {super.key});
  final OwnerbookJournal data;
  final VoidCallback? onButtonTapped;
  @override
  Widget build(BuildContext context) {
    return PreviewCard(
      primaryLabel: data.customerName,
      primaryContent: Text(context.tr.parenthesesEncoded(data.checkResult.toUpperCase())),
      primaryContentStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
          color: context.getColorScheme().error),
      buttonIcon: Icon(Icons.arrow_right),
      buttonLabel: context.tr.updateOwnerBook,
      onButtonTapped: onButtonTapped,
      children: [
        DataRowWidget(
          label: data.contractNo,
          value: data.contractDate,
        ),
        kSpaceVertical4,
        DataRowWidget(
          label: context.tr.ownerBookProductNameLabel,
          value: data.productName,
        ),
        kSpaceVertical4,
        DataRowWidget(
          label: context.tr.ownerBookStatusLabel,
          value: context.tr.ownerBookJournalDataLogWithParentheses(
            data.journalFrom!.status,
            data.journalTo!.status,
          ),
        ),
        kSpaceVertical4,
        DataRowWidget(
          label: context.tr.ownerBookExpiryDateLabel,
          value: context.tr.ownerBookJournalDataLogWithParentheses(
            data.journalFrom!.expiryDate,
            data.journalTo!.expiryDate,
          ),
        ),
        kSpaceVertical4,
        DataRowWidget(
          label: context.tr.ownerBookPlateNoLabel,
          value: context.tr.ownerBookJournalDataLogWithParentheses(
            data.journalFrom!.plateNo,
            data.journalTo!.plateNo,
          ),
        ),
        kSpaceVertical4,
        DataRowWidget(
          label: context.tr.ownerBookRemarkLabel,
          value: data.remark,
        ),
      ],
    );
  }
}
