import 'package:auto_size_text/auto_size_text.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/owner_book/confirmation/widget/item_data_row.dart';
import 'package:flutter/material.dart';

class ListBuilder extends StatelessWidget {
  const ListBuilder({
    super.key,
    required this.selectedList,
    required this.onEditClicked,
    required this.onToggled,
  });

  final List<OwnerbookJournal> selectedList;
  final Function(int) onEditClicked;
  final Function(int) onToggled;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: selectedList.length,
        itemBuilder: (_, int index) {
          var dataItem = selectedList[index];

          return Card(
            child: Container(
              child: Padding(
                padding: kPadding16,
                child: Column(
                  children: <Widget>[
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          AutoSizeText(
                            dataItem.customerName,
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                            textAlign: TextAlign.start,
                          ),
                          Checkbox(
                            value: dataItem.isChecked,
                            onChanged: (_) => onToggled(index),
                          ),
                        ]),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(context.tr.ownerBookContractLabel(
                            dataItem.contractNo, dataItem.contractDate)),
                        Text(
                            context.tr.parenthesesEncoded(
                                dataItem.checkResult.toUpperCase()),
                            style: TextStyle(
                                fontWeight: FontWeight.bold, color: Colors.red),
                            textAlign: TextAlign.center),
                      ],
                    ),
                    ItemDataRow(
                        label: context.tr.ownerBookProductNameLabel,
                        value: dataItem.productName),
                    ItemDataRow(
                        label: context.tr.ownerBookChassisNoLabel,
                        value: dataItem.chassisNo),
                    ItemDataRow(
                        label: context.tr.ownerBookEngineNoLabel,
                        value: dataItem.engineNo),
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              "OB UPDATE SECTION",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey),
                            ),
                            ItemDataRow(
                                label: context.tr.ownerBookStatusLabel,
                                value: context.tr.ownerBookJournalDataLog(
                                    dataItem.journalFrom!.status.toUpperCase(),
                                    dataItem.journalTo!.status.toUpperCase())),
                            ItemDataRow(
                                label: context.tr.ownerBookExpiryDateLabel,
                                value: context.tr.ownerBookJournalDataLog(
                                    dataItem.journalFrom!.expiryDate,
                                    dataItem.journalTo!.expiryDate)),
                            ItemDataRow(
                                label: context.tr.ownerBookPlateNoLabel,
                                value: context.tr.ownerBookJournalDataLog(
                                    dataItem.journalFrom!.plateNo,
                                    dataItem.journalTo!.plateNo)),
                            ItemDataRow(
                                label: context.tr.ownerBookRemarkLabel,
                                value: dataItem.remark),
                          ],
                        ),
                        OutlinedButton(
                            onPressed: () => onEditClicked(dataItem.contractId),
                            child: const Text('Edit')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
