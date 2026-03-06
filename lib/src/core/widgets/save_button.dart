import 'package:flutter/material.dart';

class SaveButton extends StatelessWidget {
  SaveButton({
    this.label,
    this.icon,
    required this.onPressed,
  });

  final String? label;

  final Widget? icon;

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: icon == null
          ? ElevatedButton(
              onPressed: onPressed,
              child: Text(label ?? 'Save'),
            )
          : ElevatedButton.icon(
              onPressed: onPressed,
              icon: icon!,
              label: Text(label ?? 'Save'),
            ),
    );
  }
}
