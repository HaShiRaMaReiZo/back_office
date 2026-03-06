import 'package:json_annotation/json_annotation.dart';

enum ObCheckResult {
  @JsonValue('pending')
  pending,
  @JsonValue('outdated')
  outdated,
  @JsonValue('confirmed')
  confirmed,
  @JsonValue('EDITED')
  edited,
}

extension ObCheckResultX on ObCheckResult {
  String getName() {
    switch (this) {
      case ObCheckResult.pending:
        return 'PENDING';
      case ObCheckResult.outdated:
        return 'OUTDATED';
      case ObCheckResult.confirmed:
        return 'CONFIRMED';
      case ObCheckResult.edited:
        return 'EDITED';
    }
  }
}

/*
 List<Map<String, dynamic>> checkResultList = [
    {'checkResultCode': 'pending', 'checkResultName': 'PEDNING'},
    {'checkResultCode': 'outdated', 'checkResultName': 'OUTDATED'},
    {'checkResultCode': 'confirmed', 'checkResultName': 'CONFIRMED'},
    {'checkResultCode': 'edited', 'checkResultName': 'EDITED'},
  ];
 */