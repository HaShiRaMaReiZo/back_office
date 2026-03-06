import 'package:freezed_annotation/freezed_annotation.dart';

part 'ownerbook_images_request.freezed.dart';
part 'ownerbook_images_request.g.dart';

@freezed

class OwnerbookImagesRequest with _$OwnerbookImagesRequest {
  const OwnerbookImagesRequest._();
@JsonSerializable(explicitToJson: true)
  const factory OwnerbookImagesRequest({
    @Default(null) String? fileOBData1,
    @Default(null) String? fileOBData2,
  }) = _OwnerbookImagesRequest;

  factory OwnerbookImagesRequest.fromJson(Map<String, dynamic> json) =>
      _$OwnerbookImagesRequestFromJson(json);
}

//  Map<String, dynamic> data = {"obNo": obNo}; 1 or 2 
