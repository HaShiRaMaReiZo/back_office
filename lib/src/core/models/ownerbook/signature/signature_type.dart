import 'package:json_annotation/json_annotation.dart';

enum SignatureType {
  @JsonValue('staff')
  staff,
  @JsonValue('merchant')
  merchant,
}


extension SignatureTypeX on SignatureType {
  String getName() {
    switch (this) {
      case SignatureType.staff:
        return 'Local Sales Leader';
      case SignatureType.merchant:
        return 'Merchant';
    }
  }
}