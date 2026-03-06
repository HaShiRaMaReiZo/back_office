import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class DataColumnWidget extends StatelessWidget {
  const DataColumnWidget({
    super.key,
    required this.label,
    required this.value,
    this.emptyText = '',
  });

  final String label;
  final String? value;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.getColorScheme();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: colorScheme.secondary,
            fontSize: 13,
          ),
        ),
        kSpaceVertical16,
        TextFormField(
          initialValue: (value?.isEmpty ?? true) ? emptyText : value!,
          textAlign: TextAlign.start,
          readOnly: true,
          style: TextStyle(
            fontSize: 12,
          ),
         
        ),
        // Text(
        //   (value?.isEmpty ?? true) ? emptyText : value!,
        //   textAlign: TextAlign.start,
        //   softWrap: true,
        //   style: TextStyle(
        //     fontSize: 12,
        //     color: colorScheme.secondaryContainer,
        //   ),
        // ),
      ],
    );
  }
}
