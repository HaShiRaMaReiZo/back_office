import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/owner_book/journal/widget/journal_view_card.dart';
import 'package:flutter/material.dart';

class ListBuilder extends StatelessWidget {
  const ListBuilder({
    super.key,
    required this.data,
    required this.onButtonTapped,
  });
  final List<OwnerbookJournal> data;
  final Function(int) onButtonTapped;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: data.length,
        itemBuilder: (_, int index) {
          var item = data[index];

          return JournalViewCard(
            item,
            item.checkResult == ObCheckResult.pending.name
                ? () => onButtonTapped(item.contractId)
                : null,
          );
        });
  }
}
