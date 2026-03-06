
import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class NavigateButtonBar extends StatelessWidget {
  const NavigateButtonBar({
    super.key,
    this.backText,
    this.onBack,
    this.backStyle,
    this.nextText,
    this.onNext,
    this.nextStyle,
    this.showOnNull = false,
  });

  final String? backText, nextText;
  final VoidCallback? onNext, onBack;
  final ButtonStyle? backStyle, nextStyle;
  final bool showOnNull;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (showOnNull || onBack != null)
          Expanded(
            child: ElevatedButton(
              onPressed: onBack,
              style: backStyle ?? ElevatedButton.styleFrom(),
              child: Text(backText ?? 'Back'),
            ),
          ),
        if (showOnNull || (onBack != null && onNext != null))
          kSpaceHorizontal16,
        if (showOnNull || onNext != null)
          Expanded(
            child: ElevatedButton(
              onPressed: onNext,
              style: nextStyle ?? ElevatedButton.styleFrom(),
              child: Text(nextText ?? 'Next'),
            ),
          ),
      ],
    );
  }
}
