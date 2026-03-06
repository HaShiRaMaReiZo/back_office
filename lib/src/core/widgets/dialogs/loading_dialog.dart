
import 'package:flutter/material.dart';
import 'package:back_officemape/src/core/core.dart';

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final size = context.getScreenSize().width * .3;
    return Center(
      child: SizedBox.square(
        dimension: size,
        child: Card(
          color: context.getColorScheme().surface.withOpacity(.8),
          child: const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}
