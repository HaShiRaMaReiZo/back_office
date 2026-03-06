
import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class ResendButton extends StatelessWidget {
  const ResendButton({required this.onTapped});
  final VoidCallback onTapped;

  void _onResendTapped(BuildContext context) {
    context.showConfirmDialog(
      message: 'Are you want to resend link?',
      onConfirmPressed: () => onTapped.call(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => _onResendTapped(context),
      style: ElevatedButton.styleFrom(
        backgroundColor: context.getColorScheme().secondary,
      ),
      child: Text('Resend link'),
    );
  }
}
