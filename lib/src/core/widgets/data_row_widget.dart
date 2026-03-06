
import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/widgets.dart';

class DataRowWidget extends StatelessWidget {
  const DataRowWidget({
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
    final colorScheme = context.getColorScheme();
    return Row(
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
        kSpaceHorizontal16,
        Expanded(
          child: Text(
            (value?.isEmpty ?? true) ? emptyText : value!,
            textAlign: TextAlign.end,
            softWrap: true,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}