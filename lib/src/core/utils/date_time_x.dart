import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateTimeX on DateTime {
  String format({String formatPattern = 'dd/MM/yyyy'}) {
    final dtf = DateFormat(formatPattern);
    return dtf.format(this);
  }

  String get getDateString {
    final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
    return dateFormat.format(this);
  }
}

extension DateTimeIntX on DateTime? {
  String? format({String formatPattern = 'dd/MM/yyyy'}) {
    if (this == null) return null;
    final dtf = DateFormat(formatPattern);
    return dtf.format(this!);
  }

  int daysInDifference(DateTime date) {
    if (this == null) return 0;
    final diff = this!.difference(date);
    return diff.inDays;
  }
}

extension DateTimeRangeIntX on DateTimeRange? {
  String? format({String formatPattern = 'dd/MM/yyyy'}) {
    if (this == null) return null;
    final dtf = DateFormat(formatPattern);
    return dtf.format(this!.start) + ' - ' + dtf.format(this!.end);
  }
}
