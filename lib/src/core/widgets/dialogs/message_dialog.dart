import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:back_officemape/src/core/core.dart';

class MessageDialog extends StatelessWidget {
  const MessageDialog({
    super.key,
    required this.message,
    this.title,
    this.type = LogType.info,
    this.icon,
    this.closeText,
  }) : assert(message.length > 0);

  final String? title;
  final String message;
  final LogType type;

  final Widget? icon;
  final String? closeText;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.getTextTheme();
    return IconTheme(
      data: IconThemeData(color: type.background, size: 60),
      child: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.getColorScheme().background,
            borderRadius: kBorderRadius20,
          ),
          margin: kPaddingHorizontal12 + kPaddingVertical8,
          child: Padding(
            padding: kPadding16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                icon ?? Icon(type.icon),
                kSpaceVertical16,
                if (title?.isNotEmpty ?? false) ...[
                  kSpaceVertical8,
                  Text(
                    title ?? '',
                    style: GoogleFonts.codaTextTheme(textTheme).headlineSmall,
                  ),
                ],
                kSpaceVertical8,
                Flexible(
                  child: SingleChildScrollView(
                    child: message.contains('<html>')
                        ? Html(data: message)
                        : Text(
                            message,
                            style: textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                  ),
                ),
                kSpaceVertical16,
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: type.foreground,
                    backgroundColor: type.background,
                    minimumSize: const Size(128, 38),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(closeText ?? 'Close'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
