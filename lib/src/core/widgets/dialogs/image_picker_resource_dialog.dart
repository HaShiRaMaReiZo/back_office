
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import 'package:back_officemape/src/core/core.dart';

class ImagePickerResourceDialog extends StatelessWidget {
  const ImagePickerResourceDialog({
    super.key,
    required this.message,
    this.title,
    this.type = LogType.confirm,
    this.primary,
    this.icon,
    this.confirmText,
    this.cancelText,
  }) : assert(message.length > 0);

  final String? title;
  final String message;
  final LogType type;

  final Color? primary;
  final Widget? icon;
  final String? confirmText;
  final String? cancelText;

  @override
  Widget build(BuildContext context) {
    final color = primary ?? type.background;
    final textTheme = context.getTextTheme();
    return IconTheme(
      data: IconThemeData(color: color, size: 60),
      child: SafeArea(
        child: Card(
          shape: kRoundedRectangleBorder28,
          margin: kPaddingHorizontal16 + kPaddingVertical8,
          child: Padding(
            padding: kPadding16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ImageSourceIndicator(
                      icon: Icons.camera_alt_rounded,
                      imageSource: ImageSource.camera,
                      onTap: () {
                        Navigator.pop(
                          context,
                          ImageSource.camera,
                        );
                      },
                    ),
                    _ImageSourceIndicator(
                      icon: Icons.photo_library_rounded,
                      imageSource: ImageSource.gallery,
                      onTap: () {
                        Navigator.pop(
                          context,
                          ImageSource.gallery,
                        );
                      },
                    ),
                  ],
                ),
                kSpaceVertical16,
                if (title?.isNotEmpty ?? false) ...[
                  kSpaceVertical8,
                  Text(
                    title ?? '',
                    style: GoogleFonts.codaTextTheme(textTheme).headlineSmall,
                  ),
                ],
                kSpaceVertical8,
                Text(
                  message,
                  style: textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
                kSpaceVertical16,
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: color, side: BorderSide(color: color),
                        ),
                        onPressed: () {
                          Navigator.pop(context, null);
                        },
                        child: Text(cancelText ?? 'Cancel'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ImageSourceIndicator extends StatelessWidget {
  const _ImageSourceIndicator({
    Key? key,
    required this.icon,
    required this.imageSource,
    required this.onTap,
  }) : super(key: key);

  final IconData icon;
  final ImageSource imageSource;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 100,
      child: InkWell(
        borderRadius: kBorderRadius28,
        onTap: onTap,
        child: Card(
          surfaceTintColor: context.getColorScheme().surface,
          child: Icon(
            icon,
          ),
        ),
      ),
    );
  }
}
