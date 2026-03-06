import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_form_input_data.freezed.dart';

@freezed
class LoginFormInputData with _$LoginFormInputData {
  const factory LoginFormInputData({
    required String username,
    required String password,
  }) = _LoginFormInputData;
}
