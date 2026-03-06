import 'package:flutter/material.dart';

class ItemDataRow extends StatelessWidget {
  const ItemDataRow({
    super.key,
    required this.label,
    required this.value,
    this.emptyText = '-/-',
  });

  final String label;
  final String? value;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Text(
          label,
          style:
              TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[800]),
        ),
        Text((value?.isEmpty ?? true) ? emptyText : value!),
      ],
    );
  }
}

/*
 (value?.isEmpty ?? true) ? emptyText : value!

class JournalDataRow extends StatelessWidget {
  final String label;
  final String value;

  const JournalDataRow({
    Key? key,
    required this.label,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          label,
          style:
              TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[800]),
        ),
        AutoSizeText(value),
      ],
    );
  }
}

*/