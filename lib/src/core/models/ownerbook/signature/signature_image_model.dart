import 'package:freezed_annotation/freezed_annotation.dart';

part 'signature_image_model.freezed.dart';


@freezed
class SignatureImageModel with _$SignatureImageModel {
  const SignatureImageModel._();
  const factory SignatureImageModel({
    @Default(0) int contractId,
     String? lslSignaturePath,
    String? merchantSignaturePath,
  }) = _SignatureImageModel;

}
