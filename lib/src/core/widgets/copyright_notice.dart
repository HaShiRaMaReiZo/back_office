import 'package:flutter/material.dart';

class CopyrightNotice extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
      height: 30,
      child: Align(
        alignment: Alignment.center,
        child: Text("Copyright @ ${DateTime.now().year} Rent 2 Own Myanmar",
            textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
      ));
}
