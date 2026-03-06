import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/widgets/text_form_field/clearable_text_form_field.dart';
import 'package:back_officemape/src/core/widgets/text_form_field/password_text_form_field.dart';
import 'package:back_officemape/src/features/auth/login/widgets/request_permission_dialog.dart';
import 'package:back_officemape/src/features/features.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../../../owner_book/journal/widget/date_time_status_dialog.dart';
import '../viewmodel/login_view_model.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key, required this.vm});

  final LoginViewModel vm;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  AutovalidateMode _mode = AutovalidateMode.disabled;

  void goToChangePassword() {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      Navigator.of(context).pushNamed(ChangePasswordScreen.routeName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: _mode,
      child: Column(
        children: [
          ClearableTextFormField(
            initialValue: widget.vm.formState.userName,
            required: true,
            labelText: 'Username',
            prefixIcon: const Icon(Icons.account_box),
            onChanged: widget.vm.updateUserName,
          ),
          kSpaceVertical8,
          PasswordTextFormField(
              initialValue: widget.vm.formState.password,
              required: true,
              labelText: 'Password',
              onChanged: widget.vm.updatePassword),
          kSpaceVertical20,
          Row(children: [
            Expanded(
              child: ElevatedButton(
                  child: Text(context.tr.actionLogin),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors
                          .transparent, // <--- set background color to transparent
                      builder: (context) => RequestPermissionDialog(
                        doLogin: () {
                          print("ALL PERMISSION GRANTED!");
                          widget.vm.login();
                        },
                      ),
                    );
                  }),
            ),
          ]),
          kSpaceVertical2,
          Row(children: [
            Expanded(
              child: OutlinedButton(
                child: Text('CHANGE PASSWORD'),
                onPressed: goToChangePassword,
              ),
            ),
          ]),
        ],
      ),
    );
  }
}
