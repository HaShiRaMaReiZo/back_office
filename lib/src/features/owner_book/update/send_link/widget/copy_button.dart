import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CopyButton extends StatelessWidget {
  const CopyButton({required this.link});

  final String link;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        AppLogger.i('link : $link');
        if (link.isNotEmpty) {
          Clipboard.setData(ClipboardData(text: link)).then((_) {
            'Copied!'.showInfoSnackBar(context);
          });
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: context.getColorScheme().secondary,
      ),
      child: Text('Copy link'),
    );
  }
}
