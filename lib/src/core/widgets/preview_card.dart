import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PreviewCard extends StatelessWidget {
  const PreviewCard({
    super.key,
    required this.children,
    this.margin,
    this.primaryLabel,
    this.primaryContent,
    this.primaryDivider,
    this.isViewCard = true,
    this.primaryLabelStyle,
    this.primaryContentStyle,
    this.buttonLabel,
    this.buttonIcon,
    this.onButtonTapped,
    this.onIconButtonTapped,
    this.secondaryIconButton,
    this.onSecondaryButtonTapped,
  });

  final List<Widget> children;

  final bool isViewCard;
  final EdgeInsets? margin;

  final String? primaryLabel;
  final Widget? primaryContent;
  final Widget? primaryDivider;
  final TextStyle? primaryLabelStyle;
  final TextStyle? primaryContentStyle;
  final String? buttonLabel;
  final Widget? buttonIcon;
  final Widget? secondaryIconButton;
  final VoidCallback? onButtonTapped;
  final VoidCallback? onSecondaryButtonTapped;
  final VoidCallback? onIconButtonTapped;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.getColorScheme();
    final data = [];
    for (var e in children) {
      data.add(kSpaceVertical2);
      data.add(e);
    }
    final child = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Column(
              children: [
                if (primaryLabel != null)
                  Text(
                    primaryLabel!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.secondary,
                      fontSize: 16,
                    ).merge(primaryLabelStyle),
                  ),
                if (primaryDivider != null) primaryDivider!,
                if (primaryContent != null)
                  DefaultTextStyle(
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: colorScheme.primary,
                      fontSize: 20,
                    ).merge(primaryContentStyle),
                    child: primaryContent!,
                  ),
              ],
            ),
            if (onIconButtonTapped != null)
              Align(
                alignment: Alignment.topRight,
                child: IconTheme(
                  data:
                      IconThemeData(color: context.getColorScheme().secondary),
                  child: IconButton(
                    onPressed: onIconButtonTapped,
                    icon: buttonIcon ??
                        Icon(
                          Icons.edit,
                          color: context.getColorScheme().secondary,
                        ),
                  ),
                ),
              ),
          ],
        ),
        if (primaryLabel != null || primaryContent != null) kSpaceVertical8,
        ...data,
        if (onButtonTapped != null) ...[
          kSpaceVertical8,
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onButtonTapped,
                  icon: buttonIcon ?? const Icon(Icons.edit_rounded),
                  label: Text(buttonLabel ?? 'EDIT'),
                ),
              ),
              if (onSecondaryButtonTapped != null) ...[
                kSpaceHorizontal16,
                IconButton(
                  icon: secondaryIconButton ??
                      const Icon(CupertinoIcons.delete, color: Colors.red),
                  onPressed: onSecondaryButtonTapped,
                )
              ]
            ],
          ),
        ],
      ],
    );
    return isViewCard
        ? Card(
            margin: margin,
            child: Padding(padding: kPadding16, child: child),
          )
        : Padding(
            padding: margin ?? EdgeInsets.zero,
            child: child,
          );
  }
}