import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

Future<void> showLocationPermissionRequired(BuildContext context) {
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Permission required"),
          content: Text(
              "Location permission must be always allowed for this app to function properly."),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context), child: Text("Retry")),
            ElevatedButton(
                style: ElevatedButton.styleFrom(elevation: 0),
                onPressed: () => Geolocator.openAppSettings(),
                child: Text("Okay"))
          ],
        );
      });
}
