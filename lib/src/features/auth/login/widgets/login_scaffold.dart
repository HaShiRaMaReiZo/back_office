import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class LoginScaffold<VM extends ChangeNotifier> extends StatelessWidget {
  final Widget? form;
  final bool isBusy;
  final Widget? appbar;

  const LoginScaffold({Key? key, this.appbar, required this.isBusy, this.form})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WorkLayout(
        isBusy: isBusy,
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: kPaddingHorizontal16,
                  child: Column(
                    children: [
                      _loginHeader(context),
                      form!,
                    ],
                  ),
                ),
              ),
            ),
            CopyrightNotice(),
          ],
        ));
  }

  Widget _loginHeader(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(35, 20, 35, 20),
          child: Image(
            image: new AssetImage('assets/images/r2o_hor.png'),
            fit: BoxFit.fill,
          ),
        ),
        Text(
          'BACK OFFICE APP',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: context.getColorScheme().secondary,
          ),
        ),
        !EnvConfig.isProd
            ? Text(
                '(TEST VERSION)',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.red),
              )
            : SizedBox(),
        SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
