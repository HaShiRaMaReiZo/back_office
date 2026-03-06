import 'package:json_annotation/json_annotation.dart';

enum OBstatus {
  @JsonValue('pending')
  pending,
  @JsonValue('backoffice')
  backoffice,
  @JsonValue('customer')
  customer,
  @JsonValue('archive')
  archive,
  @JsonValue('collection')
  collection,
  @JsonValue('unavailable')
  unavailable,
  @JsonValue('pos-close')
  posclose,
  @JsonValue('archive-l')
  
  archivel,
}

extension OBstatusX on OBstatus {
  String getName() {
    switch (this) {
      case OBstatus.pending:
        return 'Merchant';
      case OBstatus.backoffice:
        return 'R2O';
      case OBstatus.customer:
        return 'Customer';
      case OBstatus.archive:
        return 'Archive';
      case OBstatus.collection:
        return 'Collection';
      case OBstatus.unavailable:
        return 'Unavailable';
      case OBstatus.posclose:
        return 'Pos-Close';
      case OBstatus.archivel:
        return 'Archive-L';
    }
  }
}




/*final List<Map<String, dynamic>> obStatuses = [
  {'code': 'pending', 'name': 'Merchant'},
  {'code': 'backoffice', 'name': 'Back Office'},
  {'code': 'customer', 'name': 'Customer'},
  {'code': 'archive', 'name': 'Archive'},

  'pending','backoffice','collection','customer','unavailable','archive','pos-close','archive-l'
]; */