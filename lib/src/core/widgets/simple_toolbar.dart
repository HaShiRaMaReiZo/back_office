import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

AppBar simpleToolBar(
    {required title, IconData? icon, VoidCallback? onIconClicked}) {
  return AppBar(
    actions: [
      if (onIconClicked != null) ...[
        IconButton(
          icon: Icon(icon ?? Icons.more_vert),
          //color: Colors.white,
          onPressed: () => onIconClicked.call(),
        ),
      ]
    ],
   // leading: BackButton(color: Colors.white),
    title: AutoSizeText(title, maxLines: 1),
  );
}

/*
 title: AutoSizeText(
            'OB STAUTS CONFIRMATION',
            maxLines: 1,
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: context.getColorScheme().primaryContainer,
          leading: BackButton(
            color: Colors.white,
          ),
          actions: <Widget>[
            IconButton(
              icon: Icon(
                Icons.save_alt,
                color: Colors.white,
              ),
              onPressed: () {
                final filtered = journals
                    .where((content) => content.isChecked == true)
                    .map((content) => content.journalId)
                    .toList();

                log.i("filtered journals: $filtered");

                if (filtered.isEmpty)
                  'There is no selected journal to confirm. Please choose at least one.'
                      .showWarningSnackBar(context);
                else
                  _confirmOBStatus(filtered.join(','));
              },
            ),
          ],
*/