import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/owner_book/update/send_link/widget/preview_contract_pdf_screen.dart';
import 'package:flutter/material.dart';

class ViewContractDetailsButton extends StatelessWidget {
  const ViewContractDetailsButton({required this.link});

  final String link;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PreviewContractPdfScreen(
              url: link,
            ),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: context.getColorScheme().secondary,
      ),
      child: Text('View Owner Book Transfer Form Details'),
    );
  }
}
