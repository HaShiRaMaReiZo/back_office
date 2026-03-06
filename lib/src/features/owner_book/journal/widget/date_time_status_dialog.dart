import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/widgets/selected_group/single_selected_group.dart';
import 'package:back_officemape/src/core/widgets/text_form_field/date_picker_field.dart';
import 'package:flutter/material.dart';

/// Dialog screen with startDate , endDate and owner-book checkResult
class DateTimeStatusDialog extends StatefulWidget {
  const DateTimeStatusDialog(
      {super.key, required this.onSearch, required this.onClear});

  final Function(DateTime?, DateTime?, ObCheckResult?) onSearch;
  final VoidCallback onClear;

  @override
  State<DateTimeStatusDialog> createState() => _DateTimeStatusDialogState();
}

enum DateType { today, dateRange }

class _DateTimeStatusDialogState extends State<DateTimeStatusDialog> {
  late DateType _dateTypeSelected;
  late TextEditingController _startDateController, _endDateController;
  DateTime? _startDate, _endDate;
  late ObCheckResult _checkResult;

  @override
  void initState() {
    super.initState();
    _dateTypeSelected = DateType.today;
    _startDateController = TextEditingController(text: DateTime.now().format());
    _endDateController = TextEditingController(text: DateTime.now().format());
    _onReset();
  }

  @override
  void dispose() {
    super.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
  }

  _onReset() {
    setState(() {
      _startDate = DateTime.now();
      _endDate = DateTime.now();
      _checkResult = ObCheckResult.pending;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: kPadding16,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SingleSelectedGroup<DateType>(
              items: DateType.values,
              label: 'DateType',
              labelParser: (item) => item.name.toUpperCase(),
              selectedItem: _dateTypeSelected,
              onSelectChanged: (type) {
                setState(() {
                  _dateTypeSelected = type;
                });
              },
            ),
            if (_dateTypeSelected == DateType.dateRange) ...[
              kSpaceVertical12,
              DatePickerField(
                labelText: 'Start Date',
                required: true,
                maxTime: DateTime.now(),
                selectedDateTime: _startDate,
                onConfirm: (date) => setState(() {
                  _startDate = date;
                }),
              ),
              kSpaceVertical12,
              DatePickerField(
                labelText: 'end Date',
                required: true,
                minTime: _startDate,
                maxTime: DateTime.now(),
                selectedDateTime: _endDate,
                onConfirm: (date) => setState(() {
                  _endDate = date;
                }),
              ),
            ],
            kSpaceVertical12,
            SelectedField<ObCheckResult>(
              title: 'Check Result',
              required: true,
              selectedItem: _checkResult,
              labelParser: (item) => item.getName(),
              items: ObCheckResult.values,
              onSelected: (value) {
                setState(() {
                  _checkResult = value;
                });
              },
            ),
            kSpaceVertical8,
            TwoActionButtonBar(
              onClear: () {
                widget.onClear();
                _onReset();
                Navigator.pop(context);
              },
              onAction: () {
                widget.onSearch(_startDate, _endDate, _checkResult);
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}

// class DateTextFormField extends StatelessWidget {
//   const DateTextFormField({
//     super.key,
//     this.labelText,
//     required this.currentDate,
//     required this.controller,
//     required this.onDatePicked,
//   });
//   final String? labelText;
//   final DateTime currentDate;
//   final TextEditingController controller;
//   final Function(DateTime) onDatePicked;

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: labelText ?? 'Date',
//         suffixIcon: IconButton(
//           onPressed: () async {
//             final date = await showDatePicker(
//                 context: context,
//                 initialDate: currentDate,
//                 firstDate: DateTime(1900),
//                 lastDate: DateTime.now());
//             if (date != null) {
//               controller.text = date.format();
//               onDatePicked(date);
//               AppLogger.i('Date Selected: ${controller.text} ');
//             }
//           },
//           icon: Icon(Icons.calendar_today),
//         ),
//       ),
//     );
//   }
// }
