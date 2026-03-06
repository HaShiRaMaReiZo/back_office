import 'package:freezed_annotation/freezed_annotation.dart';

part 'contract_search_param.freezed.dart';
part 'contract_search_param.g.dart';

@freezed
class ContractSearchParam with _$ContractSearchParam {
  const ContractSearchParam._();
  @JsonSerializable(explicitToJson: true)
  const factory ContractSearchParam({
    @Default('') String? qrCodeNo,
    @Default('') String? contractNo,
    @Default('') String? customerName,
    @Default('') String? engineNo,
    @Default('') String? chassisNo,
  }) = _ContractSearchParam;

  factory ContractSearchParam.fromJson(Map<String, dynamic> json) =>
      _$ContractSearchParamFromJson(json);
}

/*
{
    "qrCodeNo": "",
    "contractNo": "292134",
    "customerName": "",
    "engineNo": "",
    "chassisNo": ""
}
*/