import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/owner_book/update/send_link/widget/copy_button.dart';
import 'package:back_officemape/src/features/owner_book/update/send_link/widget/resend_button.dart';
import 'package:flutter/material.dart';

class SendLinkMessageView extends StatelessWidget {
  const SendLinkMessageView(
      {required this.link,
      required this.phoneNo,
      required this.onSendLink,
      super.key});

  final String link;
  final VoidCallback onSendLink;
  final String phoneNo;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: kPadding16,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text.rich(
              TextSpan(
                text:
                    'A link with owner book trasnfer form details has been sent to ',
                children: [
                  TextSpan(
                    text: phoneNo,
                    style: context.getTextTheme().titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: context.getColorScheme().primaryContainer,
                        ),
                  ),
                  TextSpan(text: '\nPlease check client received it.'),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            kSpaceVertical16,
            Row(
              children: [
                Expanded(child: CopyButton(link: link)),
                kSpaceHorizontal8,
                Expanded(child: ResendButton(onTapped: onSendLink)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
