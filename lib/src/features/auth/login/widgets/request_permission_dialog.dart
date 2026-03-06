import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/core.dart';

class RequestPermissionDialog extends StatefulWidget {
  final VoidCallback? doLogin;
  RequestPermissionDialog({super.key, required this.doLogin});

  @override
  State<RequestPermissionDialog> createState() =>
      _RequestPermissionDialogState();
}

class _RequestPermissionDialogState extends State<RequestPermissionDialog> {
  @override
  Widget build(BuildContext context) {
    final textTheme = context.getTextTheme();
    return Container(
      padding: kPadding16,
      decoration: BoxDecoration(
        color: context.getColorScheme().background,
        borderRadius:
            BorderRadius.only(topLeft: kRadius20, topRight: kRadius20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Permission Required",
            style: GoogleFonts.codaTextTheme(textTheme).headlineSmall,
          ),
          kSpaceVertical16,
          Text(
            "This app may not work correctly without the requested permissions. Please click \"ALLOW\" button to grant the required permission.",
            style: GoogleFonts.codaTextTheme(textTheme).bodyMedium,
          ),
          kSpaceVertical16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(128, 38),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.redAccent,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('CLOSE'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(128, 38),
                  foregroundColor: Colors.white,
                  backgroundColor: Themes.secondaryColor,
                ),
                onPressed: () async {
                  // grant permission and do login process
                  Map<Permission, PermissionStatus> statuses = await [
                    Permission.location,
                    Permission.contacts,
                    Permission.sms,
                    Permission.phone
                  ].request();

                  if (statuses[Permission.sms] == PermissionStatus.granted &&
                      statuses[Permission.contacts] ==
                          PermissionStatus.granted &&
                      statuses[Permission.location] ==
                          PermissionStatus.granted &&
                      statuses[Permission.phone] == PermissionStatus.granted) {
                    Navigator.pop(context);
                    widget.doLogin!.call();
                  } else if (statuses[Permission.sms] ==
                          PermissionStatus.permanentlyDenied ||
                      statuses[Permission.contacts] ==
                          PermissionStatus.permanentlyDenied ||
                      statuses[Permission.location] ==
                          PermissionStatus.permanentlyDenied ||
                      statuses[Permission.phone] ==
                          PermissionStatus.permanentlyDenied) {
                    //GOTO settings
                    context.showErrorDialog(
                        "Required permissions are permanently denied. Please go to the settings and grant permissions.",
                        onClosePressed: () {
                      openAppSettings();
                    });
                  } else {
                    context.showErrorDialog(
                        "Required permissions are permanently denied. Please go to the settings and grant permissions.",
                        onClosePressed: () {
                      openAppSettings();
                    });

                    print(
                        "${statuses[Permission.sms]}, ${statuses[Permission.contacts]}, ${statuses[Permission.location]}, ${statuses[Permission.phone]}");
                  }
                },
                child: Text('ALLOW'),
              ),
            ],
          )
        ],
      ),
    );
  }
}
