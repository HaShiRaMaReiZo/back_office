import 'package:freezed_annotation/freezed_annotation.dart';
part 'owner_book_image.freezed.dart';

@freezed
class OwnerBookImage with _$OwnerBookImage {
  const OwnerBookImage._();
  const factory OwnerBookImage({
    required int contractId,
    required int assetId,
    @Default('') String? image1,
    @Default('') String? image2,
    String? message,
  }) = _OwnerBookImage;


}
