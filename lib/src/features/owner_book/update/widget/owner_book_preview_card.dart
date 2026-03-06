import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/owner_book/update/widget/update_owner_book_status.dart';
import 'package:flutter/material.dart';

class OwnerBookPreviewCard extends StatelessWidget {
  const OwnerBookPreviewCard(this.data, this.action,
      {super.key, required this.onCallBack});
  final ContractInfoResponse data;
  final Function(dynamic) onCallBack;

  final String action;

  @override
  Widget build(BuildContext context) {
    return PreviewCard(
      primaryLabel: 'Update Owner Book',
      onButtonTapped: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UpdateOwnerBookStatus(
              data: data.toDomainOwnerBookData(),
              action: action,
            ),
          ),
        ).then(onCallBack);
      },
      children: [
        DataRowWidget(
          label: 'Owner Book Status',
          value: data.ownerBookStatus.getName(),
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Expiry Date',
          value: data.ownerBookExpiryDate?.format(),
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Plate No',
          value: data.plateNo,
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Merchant Phone Number',
          value: '',
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Remark',
          value: '',
        ),
      ],
    );
  }
}
