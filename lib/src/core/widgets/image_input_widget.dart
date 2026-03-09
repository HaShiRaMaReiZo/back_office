import 'dart:io';

import 'package:back_officemape/src/core/core.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as sysPaths;

class ImageInputWidget extends StatefulWidget {
  final Function? onSelectImage;
  final String? fileTitle;
  final String? fileUrl;
  final File? pickedFile;

  ImageInputWidget({
    this.onSelectImage,
    this.fileTitle,
    this.pickedFile,
    this.fileUrl,
  });

  @override
  _ImageInputWidgetState createState() => _ImageInputWidgetState();
}

class _ImageInputWidgetState extends State<ImageInputWidget> {
  bool _isInit = true;
  File? _storedImage;
  String? _fileUrl;

  Future<void> _choosePicture(ImageSource source) async {
    final _pickImage =
        await ImagePicker().pickImage(source: source, imageQuality: 50);

    CroppedFile? croppedFile;

    if (_pickImage != null) {
      final imageCropper = ImageCropper();
      croppedFile = await imageCropper.cropImage(
        sourcePath: _pickImage.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Cropper',
            toolbarColor: Theme.of(context).primaryColor,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          ),
          IOSUiSettings(
            minimumAspectRatio: 1.0,
          )
        ],
      );
    }

    if (croppedFile == null) {
      return;
    }

    final appDir = await sysPaths.getApplicationDocumentsDirectory();
    final fileName = path.basename(_pickImage!.path);
    final savedImage =
        await File(croppedFile.path).copy('${appDir.path}/$fileName');
    AppLogger.i('Cropped File Name: $fileName');

    setState(() {
      _storedImage = savedImage;
    });
    widget.onSelectImage!(_storedImage);
  }

  @override
  void initState() {
    print('widget.pickedFile ${widget.pickedFile}');
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if (_isInit) {
      setState(() {
        _storedImage = widget.pickedFile;
        _fileUrl = widget.fileUrl;
      });
    }
    setState(() {
      _isInit = false;
    });
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.fileTitle ?? 'Image',
          textAlign: TextAlign.start,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        kSpaceVertical4,
        _storedImage != null
            ? Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(image: FileImage(_storedImage!)),
                ),
              )
            : Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: (_fileUrl == null)
                    ? Center(
                        child: Text("No Image",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey)),
                      )
                    : CachedNetworkImage(
                        imageUrl: _fileUrl!,
                        placeholder: (context, url) => Container(
                          padding: kPaddingHorizontal16,
                          alignment: Alignment.center,
                          color: context.getColorScheme().surfaceVariant,
                          child: const CircularProgressIndicator(),
                        ),
                        errorWidget: (context, url, error) {
                          final String message;
                          if (error is HttpException) {
                            message = error.message;
                          } else {
                            message = error.toString();
                          }
                          return Container(
                            padding: kPaddingHorizontal16,
                            alignment: Alignment.center,
                            color: context.getColorScheme().surfaceVariant,
                            child: Text(
                              message,
                              style: TextStyle(
                                color: context.getColorScheme().error,
                                fontSize: 16,
                              ),
                            ),
                          );
                        },
                        // errorWidget: (context, url, error) => Icon(
                        //   Icons.error,
                        //   color: context.getColorScheme().error,
                        // ),
                      )),
        kSpaceVertical4,
        _storedImage == null && _fileUrl == null
            ? Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 18),
                  child: Text(
                    "This field is required.",
                    style: TextStyle(color: Colors.red, fontSize: 13),
                    textAlign: TextAlign.start,
                  ),
                ),
              )
            : SizedBox(),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              child: Row(
                children: [
                  Icon(Icons.image_outlined),
                  SizedBox(
                    width: 5,
                  ),
                  Text("Gallery")
                ],
              ),
              onPressed: () async {
                await _choosePicture(ImageSource.gallery);
              },
            ),
            TextButton(
              child: Row(
                children: [
                  Icon(Icons.camera_alt_outlined),
                  SizedBox(
                    width: 5,
                  ),
                  Text("Camera")
                ],
              ),
              onPressed: () async {
                await _choosePicture(ImageSource.camera);
              },
            ),
          ],
        ),
      ],
    );
  }
}
