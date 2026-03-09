import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:signature/signature.dart';

import 'package:back_officemape/src/core/core.dart';

class SignatureResourceDialog extends StatefulWidget {
  const SignatureResourceDialog({
    super.key,
    required this.title,
    this.type = LogType.confirm,
    this.primary,
    required this.confirmText,
    required this.cancelText,
    required this.onConfirmPressed,
    this.onCancelPressed,
  });

  final String title;
  final LogType type;
  final Color? primary;
  final String confirmText;
  final String cancelText;
  final Function onConfirmPressed;
  final VoidCallback? onCancelPressed;

  @override
  State<SignatureResourceDialog> createState() =>
      _SignatureResourceDialogState();
}

class _SignatureResourceDialogState extends State<SignatureResourceDialog> {
  late SignatureController controllerSignature;
  File? imageSignature;

  void _onImageSignatureChanged({File? image}) {
    setState(() {
      imageSignature = image;
    });
  }

  @override
  void initState() {
    super.initState();
    // initializing the signature controller
    controllerSignature = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black,
    
      exportBackgroundColor: Colors.white,
      exportPenColor: Colors.blue[900],
    );
  }

  @override
  void dispose() {
    controllerSignature.dispose();
    imageSignature = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.primary ?? widget.type.background;
    final textTheme = context.getTextTheme();
    return Dialog(
      child: DefaultTabController(
        length: 2,
        child: Builder(builder: (BuildContext context) {
          final tabController = DefaultTabController.of(context);
          tabController.addListener(() {
            if (tabController.indexIsChanging) {
              // when the index of current tab is changing, clear the data
              switch (tabController.index) {
                case 0:
                  {
                    _onImageSignatureChanged(image: null);
                    break;
                  }
                case 1:
                  {
                    controllerSignature.clear();
                  }
              }
            }
          });
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: kPadding12,
                child: Text(
                  widget.title,
                  style: textTheme.titleMedium,
                ),
              ),
              TabBar(
                labelColor: color,
                tabs: [
                  Tab(text: 'Draw'),
                  Tab(text: 'Upload'),
                ],
              ),
              SizedBox(
                height: context.getScreenSize().height / 2,
                child: TabBarView(
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    SignatureDrawCard(
                      controller: controllerSignature,
                      onSignatureSaved: _onControllerSignatureSaved,
                    ),
                    SignatureUploadCard(
                      onImageSelected: _onImageSignatureChanged,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: kPadding8,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(widget.cancelText)),
                    kSpaceHorizontal8,
                    ElevatedButton(
                        onPressed: () async {
                          Navigator.of(context).pop();
                          final signature = await _onSignatureConfirmed(
                            DefaultTabController.of(context).index,
                          );
                          widget.onConfirmPressed(signature);
                        },
                        child: Text(widget.confirmText))
                  ],
                ),
              )
            ],
          );
        }),
      ),
    );
  }

  void _onControllerSignatureSaved() async {
    final signature = await controllerSignature.toPngBytes();

    // var dir = await getTemporaryDirectory();
    // final savedImage = File('${dir.path} + /signature.png');
    // if (!await savedImage.exists()) {
    //   savedImage.create(recursive: true);
    // }
    // savedImage.writeAsBytes(signature!);

    await ImageGallerySaverPlus.saveImage(
      signature!,
      quality: 60,
      name: 'signature',
    );
    'saved to gallery'.showInfoSnackBar(context);
  }

  Future<String?> _onSignatureConfirmed(int? index) async {
    switch (index) {
      case 0:
        {
          return (controllerSignature.points.isNotEmpty)
              ? await _exportSignature()
              : null;
        }
      case 1:
        {
          return (imageSignature != null)
              ? base64Encode(imageSignature!.readAsBytesSync())
              : null;
        }
    }
    return null;
  }

  /// Convert signatureController to Future<Uint8List?>
  /// and then encode to base64 String format
  Future<String> _exportSignature() async {
    final signature = await controllerSignature.toPngBytes();
    final finalSignature = base64Encode(signature!);

    await Clipboard.setData(ClipboardData(text: finalSignature));

    controllerSignature.dispose();
    return finalSignature;
  }
}

class SignatureUploadCard extends StatefulWidget {
  const SignatureUploadCard({
    Key? key,
    required this.onImageSelected,
  }) : super(key: key);

  final Function onImageSelected;

  @override
  State<SignatureUploadCard> createState() => _SignatureUploadCardState();
}

class _SignatureUploadCardState extends State<SignatureUploadCard> {
  File? selectedImage;

  void _onImageChanged({File? image}) {
    setState(() {
      selectedImage = image;
    });
    widget.onImageSelected(image: selectedImage);
  }

  Future<void> _choosePicture() async {
    final pickedImage = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 50);
    _onImageChanged(image: File(pickedImage!.path));
  }

  @override
  void dispose() {
    selectedImage = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 6),
        selectedImage == null
            ? TextButton(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.image_outlined),
                    SizedBox(
                      width: 5,
                    ),
                    Text("Gallery")
                  ],
                ),
                onPressed: () async {
                  await _choosePicture();
                },
              )
            : Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(image: FileImage(selectedImage!)),
                  border: Border.all(
                    width: 1,
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
        TextButton(
          onPressed: () {
            _onImageChanged(image: null);
          },
          child: const Text(
            'Clear Signature',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class SignatureDrawCard extends StatelessWidget {
  const SignatureDrawCard({
    Key? key,
    required this.controller,
    required this.onSignatureSaved,
  }) : super(key: key);

  final SignatureController controller;
  final VoidCallback onSignatureSaved;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        kSpaceVertical8,
        Stack(
          alignment: AlignmentDirectional.topStart,
          children: [
            Padding(
              padding: kPaddingHorizontal12,
              child: Signature(
                controller: controller,
                height: context.getScreenSize().height / 2.45,
                width: context.getScreenSize().width,
                backgroundColor: Colors.white,
              ),
            ),
            Positioned(
              top: 5,
              right: 17,
              child: InkWell(
                splashColor: Colors.amberAccent,
                onTap: () {
                  onSignatureSaved.call();
                },
                child: const Icon(
                  Icons.save_alt_sharp,
                  size: 30,
                ),
              ),
            ),
          ],
        ),
        kSpaceVertical8,
        TextButton(
          onPressed: () => controller.clear(),
          child: const Text('Clear Signature'),
        ),
      ],
    );
  }
}
