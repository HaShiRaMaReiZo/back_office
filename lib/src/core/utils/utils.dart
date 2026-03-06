export 'string.dart';
export 'bool_x.dart';
export 'custom_bool_converter.dart';
export 'custom_date_time_converter.dart';
export 'date_time_x.dart';


import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

Future<dynamic> jsonFromFile(String path) async {
  final jsonString = await rootBundle.loadString(path);
  return jsonDecode(jsonString);
}

Future<XFile?> takePhoto({
  int? imageQuality,
  ImageSource imageSource = ImageSource.camera,
}) async {
  if (kDebugMode && Platform.isIOS) {
    imageSource = ImageSource.gallery;
  }
  final imageFile = await ImagePicker().pickImage(
    source: imageSource,
    imageQuality: imageQuality ?? 50,
  );
  return imageFile;
}


extension ContextX on BuildContext {
  MediaQueryData getMediaQuery() => MediaQuery.of(this);

  Size getScreenSize() => getMediaQuery().size;

  Orientation getOrientation() => getMediaQuery().orientation;

  ThemeData getTheme() => Theme.of(this);

  ColorScheme getColorScheme() => getTheme().colorScheme;

  TextTheme getTextTheme() => getTheme().textTheme;
}