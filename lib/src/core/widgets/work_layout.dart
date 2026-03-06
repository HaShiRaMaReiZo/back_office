import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

/// Layout with a busy state with an optional appbar.
class WorkLayout extends StatelessWidget {
  final bool isBusy;
  final Widget child;
  final AppBar? appBar;
  final bool showFloatingButton;
  final VoidCallback? floatAction;
  final String? floatText;

  final FloatingActionButtonLocation? floatPosition;

  const WorkLayout(
      {super.key,
      required this.isBusy,
      required this.child,
      this.appBar,
      this.floatPosition,
      this.floatAction,
      this.floatText,
      this.showFloatingButton = false});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration.zero, () {
      if (isBusy) {
        context.loaderOverlay.show();
      } else {
        context.loaderOverlay.hide();
      }
    });

    return Scaffold(
      appBar: appBar,
      body: SafeArea(
        child: child,
      ),
      floatingActionButtonLocation: floatPosition,
      floatingActionButton: showFloatingButton
          ? FloatingActionButton(
              onPressed: floatAction,
              child: Text(floatText ?? 'Next'),
            )
          : null,
    );
  }
}
