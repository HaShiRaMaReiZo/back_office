import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/features/owner_book/update/signature/loading_signature.widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class SignatureCard extends StatelessWidget {
  const SignatureCard({
    Key? key,
    required this.fileTitle,
    required this.onConfirm,
    this.fileUrl,
  }) : super(key: key);

  final Function onConfirm;
  final String fileTitle;
  final String? fileUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: kPaddingHorizontal8,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                fileTitle,
                style: context.getTextTheme().titleMedium,
              ),
              TextButton.icon(
                  onPressed: () {
                    context.showSignatureResoureDialog(
                        title: '$fileTitle Signature',
                        onConfirmPressed: (signature) {
                          onConfirm(signature);
                        });
                  },
                  icon: const Icon(Icons.create),
                  label: const Text('Signature')),
            ],
          ),
        ),
        kSpaceVertical4,
        Container(
          height: 260,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: Colors.grey),
            borderRadius: BorderRadius.circular(10),
          ),
          child: fileUrl == null
              ? Center(
                  child: Text("No Signature",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey)),
                )
              : CachedNetworkImage(
                  width: context.getMediaQuery().size.width,
                  height: context.getMediaQuery().size.height,
                  imageUrl: fileUrl!,
                  imageBuilder: (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                          image: DecorationImage(image: imageProvider))),
                  placeholder: (context, url) => const LoadingSignatureWidget(),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
        ),
        kSpaceVertical4,
        fileUrl == null
            ? Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: kPadding8,
                  child: Text(
                    'This field is required.',
                    style: TextStyle(color: Colors.red, fontSize: 13),
                    textAlign: TextAlign.start,
                  ),
                ),
              )
            : SizedBox(),
      ],
    );
  }
}
