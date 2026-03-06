import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';

class DatePickerField extends StatefulWidget {
  const DatePickerField({
    super.key,
    required this.labelText,
    required this.onConfirm,
    this.selectedDateTime,
    this.dateFormat,
    this.errorText,
    this.validator,
    this.required = false,
    this.maxTime,
    this.minTime,
  });

  final String labelText;
  final Function(DateTime?) onConfirm;
  final DateTime? selectedDateTime;
  final String? dateFormat;
  final String? errorText;
  final FormFieldValidator<String>? validator;
  final bool required;
  final DateTime? maxTime;
  final DateTime? minTime;

  @override
  State<DatePickerField> createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<DatePickerField> {
  final df = DateFormat('dd/MM/yyyy');
  final _controller = TextEditingController();
  bool _clearable = false;

  _setDateText(DateTime? date) {
    _controller.text = date == null ? '' : df.format(date);
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _clearable = _controller.text.isNotEmpty);
    });
    _setDateText(widget.selectedDateTime);
  }

  @override
  void didUpdateWidget(covariant DatePickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDateTime != widget.selectedDateTime) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _setDateText(widget.selectedDateTime);
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.getColorScheme();
    return TextFormField(
      readOnly: true,
      controller: _controller,
      onTap: () {
        // DatePicker.showDatePicker(
        //   context,
        //   minTime: widget.minTime ?? DateTime(1900),
        //   maxTime: widget.maxTime ?? DateTime.now(),
        //   currentTime: widget.selectedDateTime ?? DateTime.now(),
        //   onConfirm: widget.onConfirm,
        //   theme: DatePickerTheme(
        //     backgroundColor: colorScheme.surface,
        //     cancelStyle: TextStyle(color: colorScheme.onSurface),
        //     itemStyle: TextStyle(color: colorScheme.onSecondaryContainer),
        //   ),
        // ).then((_) {
        //   FocusScope.of(context).requestFocus(FocusNode());
        // });
        DateTime today = DateTime.now();
        showDatePicker(
                context: context,
                initialDate: widget.selectedDateTime ?? today,
                firstDate: widget.minTime ?? DateTime(1900),
                lastDate: widget.maxTime ?? DateTime(today.year + 5))
            .then((value) {
          FocusScope.of(context).requestFocus(FocusNode());
          widget.onConfirm.call(value);
        });
      },
      validator: (text) {
        if (widget.required && (text == null || text.isEmpty)) {
          return context.tr.errorRequired(widget.labelText);
        }
        return widget.validator?.call(text);
      },
      decoration: InputDecoration(
        label: Text.rich(
          TextSpan(text: widget.labelText, children: [
            if (widget.required)
              const TextSpan(
                style: TextStyle(color: Colors.red),
                text: ' *',
              ),
          ]),
        ),
        errorText: widget.errorText,
        prefixIcon: const Icon(Icons.calendar_month_rounded),
        suffixIcon: _clearable
            ? IconButton(
                onPressed: () {
                  _controller.text = '';
                  widget.onConfirm(null);
                },
                icon: const Icon(Icons.clear_rounded),
              )
            : null,
      ),
    );
  }
}
