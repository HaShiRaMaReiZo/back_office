import 'package:back_officemape/src/core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'signatures_response.freezed.dart';
part 'signatures_response.g.dart';

@freezed
class SignaturesResponse with _$SignaturesResponse {
  const SignaturesResponse._();
  @JsonSerializable(explicitToJson: true)
  factory SignaturesResponse({
    @Default(null) SignatureResponse? staff,
    @Default(null) SignatureResponse? merchant,
  }) = _SignaturesResponse;

  factory SignaturesResponse.fromJson(Map<String, dynamic> json) =>
      _$SignaturesResponseFromJson(json);

  SignatureImageModel toDomainModel(int contractId) {
    return SignatureImageModel(
      contractId: contractId,
      lslSignaturePath: staff?.localPath ?? null,
      merchantSignaturePath: merchant?.localPath ?? null,
    );
  }
}

@freezed
class SignatureResponse with _$SignatureResponse {
  const SignatureResponse._();
  factory SignatureResponse({
    required int ownerBookTransferSignatureId,
    required int contractId,
    required String localPath,
    required String googleDrivePath,
    @Default(SignatureType.staff) SignatureType type,
  }) = _SignatureResponse;

  factory SignatureResponse.fromJson(Map<String, dynamic> json) =>
      _$SignatureResponseFromJson(json);
}
