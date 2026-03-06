import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class SearchFieldWidget extends StatefulWidget {
  final String _labelText;
  final TextEditingController _textEditingController;
  final FocusNode? _userNameFocusNode;

  SearchFieldWidget(
      this._labelText, this._textEditingController, this._userNameFocusNode);

  @override
  _SearchFieldWidgetState createState() => _SearchFieldWidgetState();
}

class _SearchFieldWidgetState extends State<SearchFieldWidget> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textInputAction: TextInputAction.done,
      controller: widget._textEditingController,
      focusNode: widget._userNameFocusNode,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(15),
        labelText: widget._labelText,
        labelStyle: Theme.of(context).textTheme.titleMedium,
        focusedBorder: OutlineInputBorder(
          // borderRadius: BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide(
            color: context.getColorScheme().primary,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          // borderRadius: BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide(
            color: context.getColorScheme().primary,
            width: 1,
          ),
        ),
        suffixIcon: IconButton(
          icon: Icon(Icons.clear),
          onPressed: () => WidgetsBinding.instance.addPostFrameCallback(
              (_) => widget._textEditingController.clear()),
        ),
      ),
    );
  }
}
