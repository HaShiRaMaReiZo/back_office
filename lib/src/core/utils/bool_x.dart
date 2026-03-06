import 'package:flutter/material.dart';

extension BoolX on bool {
  int get toApiInt => this == true ? 1 : 0;

  String toYesNo(BuildContext context) =>
      (this ? 'Yes' : 'No').toUpperCase();
}

extension BoolNullableX on bool? {
  int get toApiInt => this == true ? 1 : 0;

  String toYesNo(BuildContext context) =>
      ((!(this ?? true)) ? 'No' : 'Yes')
          .toUpperCase();
}

extension BoolIntX on int? {
  bool get toBool => this == null ? false : this == 1;

  String toYesNo(BuildContext context) =>
      (this == 1 ? 'Yes' : 'No').toUpperCase();
}




