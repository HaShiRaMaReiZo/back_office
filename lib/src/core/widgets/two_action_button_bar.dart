import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class TwoActionButtonBar extends StatelessWidget {
  const TwoActionButtonBar({
    super.key,
    this.clearText,
    this.clearIcon,
    this.clearStyle,
    this.onClear,
    this.actionText,
    this.actionIcon,
    this.actionStyle,
    this.onAction,
    this.showOnNull = false,
  });

  final String? clearText, actionText;
  final IconData? clearIcon, actionIcon;
  final ButtonStyle? clearStyle, actionStyle;
  final VoidCallback? onClear, onAction;
  final bool showOnNull;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (showOnNull || onClear != null)
          ElevatedButton.icon(
            onPressed: onClear,
            style: clearStyle ?? ElevatedButton.styleFrom(),
            icon: Icon(clearIcon ?? Icons.clear),
            label: Text(clearText ?? 'Clear'),
          ),
        if (showOnNull || (onClear != null && onAction != null))
          kSpaceHorizontal16,
        if (showOnNull || onAction != null)
          ElevatedButton.icon(
              onPressed: onAction,
              style: actionStyle ?? ElevatedButton.styleFrom(),
              label: Text(actionText ?? 'Search'),
              icon: Icon(actionIcon ?? Icons.search)),
      ],
    );
  }
}
