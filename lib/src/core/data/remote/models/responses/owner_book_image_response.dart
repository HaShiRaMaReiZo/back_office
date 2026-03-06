import 'package:back_officemape/src/features/owner_book/update/models/owner_book_image.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_book_image_response.freezed.dart';
part 'owner_book_image_response.g.dart';

@freezed
class OwnerBookImageResponse with _$OwnerBookImageResponse {
  const OwnerBookImageResponse._();
  @JsonSerializable(explicitToJson: true)
  factory OwnerBookImageResponse({
    required int assetId,
    required int contractId,
    @Default(null) String? ownerBookPathPage1,
    @Default(null) String? ownerBookPathPage2,
  }) = _OwnerBookImageResponse;

  factory OwnerBookImageResponse.fromJson(Map<String, dynamic> json) =>
      _$OwnerBookImageResponseFromJson(json);

  OwnerBookImage toDomainModel({String? msg}) {
    return OwnerBookImage(
        contractId: contractId,
        assetId: assetId,
        image1: ownerBookPathPage1,
        image2: ownerBookPathPage2,
        message: msg);
  }
}
