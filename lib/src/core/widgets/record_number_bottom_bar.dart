import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
class RecordNumerBottomBar extends StatelessWidget {
  const RecordNumerBottomBar({
    Key? key,
    required this.number,
  }) : super(key: key);

  final int number;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "(Total " +
              NumberFormat("#,###").format(number) +
              " records found.)",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black87),
        ),
        Divider(),
      ],
    );
  }
}