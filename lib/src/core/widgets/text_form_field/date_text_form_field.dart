import 'package:back_officemape/src/core/utils/date_time_x.dart';
import 'package:flutter/material.dart';

class DateTextFormField extends StatelessWidget {
  const DateTextFormField({
    super.key,
    this.labelText,
    required this.currentDate,
    required this.controller,
    required this.onDatePicked,
  });
  final String? labelText;
  final DateTime currentDate;
  final TextEditingController controller;
  final Function(DateTime) onDatePicked;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText ?? 'Date',
        suffixIcon: IconButton(
          onPressed: () async {
            final date = await showDatePicker(
                context: context,
                initialDate: currentDate,
                firstDate: DateTime(1900),
                lastDate: DateTime.now());
            if (date != null) {
              controller.text = date.format();
              onDatePicked(date);
            }
          },
          icon: Icon(Icons.calendar_today),
        ),
      ),
    );
  }
}
