import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PasswordTextFormField extends StatefulWidget {
  const PasswordTextFormField({
    super.key,
    this.controller,
    this.focusNode,
    this.decoration,
    this.label,
    this.labelText,
    this.errorText,
    this.initialValue,
    this.prefixIcon,
    this.onChanged,
    this.onSaved,
    this.textAlign = TextAlign.start,
    this.inputFormatters,
    this.validator,
    this.required = false,
    this.readOnly = false,
    this.onTap,
    this.onFieldSubmitted,
    this.enabled = true,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final InputDecoration? decoration;

  final Widget? label;
  final String? labelText;
  final String? errorText;
  final String? initialValue;
  final Widget? prefixIcon;
  final ValueChanged<String>? onChanged;
  final FormFieldSetter<String>? onSaved;
  final TextAlign textAlign;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final bool required;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onFieldSubmitted;
  final bool enabled;

  @override
  State<PasswordTextFormField> createState() => _PasswordTextFormFieldState();
}

class _PasswordTextFormFieldState extends State<PasswordTextFormField> {
  late final _controller = widget.controller ?? TextEditingController();
  bool _clearable = false;
  bool _hide = true;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
      _controller.text = widget.initialValue!;
    }

    _controller.addListener(() {
      setState(() {
        _clearable = _controller.text.isNotEmpty;
      });
      widget.onChanged?.call(_controller.text);
    });
  }

  @override
  void didUpdateWidget(covariant oldWidget) {
    super.didUpdateWidget(oldWidget);
    Future.delayed(Duration.zero, () {
      // _controller.text = widget.initialValue ?? '';
      if (widget.initialValue != null &&
        //  widget.initialValue!.isNotEmpty &&
          widget.initialValue != _controller.text) {
        _controller.text = widget.initialValue!;
      }
      _errorText = widget.errorText;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final decoration = widget.decoration ?? const InputDecoration();
    return TextFormField(
      controller: _controller,
      focusNode: widget.focusNode,
      obscureText: _hide,
      obscuringCharacter: '●',
      textAlign: widget.textAlign,
      inputFormatters: widget.inputFormatters,
      enabled: widget.enabled,
      validator: (text) {
        if (widget.required && (text == null || text.isEmpty)) {
          return context.tr.errorRequired(widget.labelText ?? '');
        }
        if (widget.required && text!.length < 6) {
          return '${widget.labelText} must be at least 6 character long.';
        }
        return widget.validator?.call(text);
      },
      onTap: widget.onTap,
      onFieldSubmitted: widget.onFieldSubmitted,
      onSaved: widget.onSaved,
      decoration: decoration.copyWith(
        label: Text.rich(
          TextSpan(text: widget.labelText, children: [
            if (widget.required)
              const TextSpan(
                style: TextStyle(color: Colors.red),
                text: ' *',
              ),
          ]),
        ),
        hintText: '${widget.labelText}',
        prefixIcon: widget.prefixIcon,
        errorText: _errorText,
        suffixIcon: _clearable
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _hide = !_hide;
                  });
                },
                icon: Icon(_hide
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_rounded),
              )
            : null,
      ),
    );
  }
}
/*

class PasswordTextFormField extends StatefulWidget {
  const PasswordTextFormField({super.key});

  @override
  State<PasswordTextFormField> createState() => _PasswordTextFormFieldState();
}

class _PasswordTextFormFieldState extends State<PasswordTextFormField> {
  bool _hide = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: context.read<LoginViewModel>().password,
      obscureText: _hide,
      obscuringCharacter: '●',
      onChanged: (text) {
        context.read<LoginViewModel>().onPasswordUpdate(text);
      },
      validator: (text) {
        if (text == null || text.isEmpty) {
          return context.tr.errorRequired(context.tr.titlePassword);
        }
        if (text.length < 6) {
          return context.tr.errorShortPassword;
        }
        return null;
      },
      decoration: InputDecoration(
        label: Text.rich(
          TextSpan(text: context.tr.titlePassword, children: [
            const TextSpan(
              style: TextStyle(color: Colors.red),
              text: ' *',
            ),
          ]),
        ),
        prefixIcon: const Icon(Icons.lock_rounded),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              _hide = !_hide;
            });
          },
          icon: Icon(
            _hide ? Icons.visibility_off_rounded : Icons.visibility_rounded,
          ),
        ),
      ),
    );
  }
}
*/