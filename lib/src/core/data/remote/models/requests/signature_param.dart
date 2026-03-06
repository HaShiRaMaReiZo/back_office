import 'package:freezed_annotation/freezed_annotation.dart';

part 'signature_param.freezed.dart';
part 'signature_param.g.dart';

@freezed
class SignatureParam with _$SignatureParam {
  const SignatureParam._();
  @JsonSerializable(explicitToJson: true)
  const factory SignatureParam({
    required String type,
    required String data,
  }) = _SignatureParam;

  factory SignatureParam.fromJson(Map<String, dynamic> json) =>
      _$SignatureParamFromJson(json);
}
