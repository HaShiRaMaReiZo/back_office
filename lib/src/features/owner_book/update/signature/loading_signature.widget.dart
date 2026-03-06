import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class LoadingSignatureWidget extends StatelessWidget {
  const LoadingSignatureWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = context.getMediaQuery().size.width;
    return SizedBox(
      width: width,
      height: width,
      child: const Card(
        elevation: 1,
        child: Padding(
            padding: EdgeInsets.all(4),
            child: Center(
              child: CircularProgressIndicator(),
            )),
      ),
    );
  }
}
/*

 Container(
                          padding: kPaddingHorizontal16,
                          alignment: Alignment.center,
                          color: context.getColorScheme().surfaceVariant,
                          child: const CircularProgressIndicator(),
                        );
                        */