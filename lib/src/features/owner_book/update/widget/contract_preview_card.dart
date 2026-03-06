import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/widgets.dart';

class ContractPreviewCard extends StatelessWidget {
  const ContractPreviewCard(this.data, {super.key, this.onRefresh});
  final ContractInfoResponse data;
   final VoidCallback? onRefresh;
  @override
  Widget build(BuildContext context) {
    return PreviewCard(
      primaryLabel: 'Contract Information',
      children: [
        DataRowWidget(
          label: 'Sales Area',
          value: data.salesAreaName,
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Customer Name',
          value: data.customerName,
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Contract No',
          value: data.contractNo,
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Contract Date',
          value: data.contractDate,
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Contract Status',
          value: data.contractStatus,
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Product Name',
          value: data.productName,
        ),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Engine No',
          value: data.engineNo,
        ),
        kSpaceVertical8,
        DataRowWidget(label: 'Chassis No', value: data.chassisNo ?? ''),
        kSpaceVertical8,
        DataRowWidget(label: 'Plate No', value: data.plateNo ?? ''),
        kSpaceVertical8,
        DataRowWidget(
            label: 'Owner Book Received',
            value: data.ownerBookReceived.toYesNo(context)),
        kSpaceVertical8,
        DataRowWidget(
            label: 'Owner Book Status', value: data.ownerBookStatus.getName()),
        kSpaceVertical8,
        DataRowWidget(
            label: 'Owner Book Expiry Date',
            value: data.ownerBookExpiryDate.format()),
        kSpaceVertical8,
        DataRowWidget(
          label: 'Merchant Name',
          value: data.merchantName,
        ),
      ],
    );
  }
}
