class StoreCallLogModel {
  late String name;
  late String type;
  late String dateTime;
  late String duration;
  late String phoneNumber;
  late String simDisplayName;

  StoreCallLogModel(
      {required this.name,
      required this.type,
      required this.dateTime,
      required this.duration,
      required this.phoneNumber,
      required this.simDisplayName});

  factory StoreCallLogModel.fromJson(Map<String, dynamic> json) =>
      StoreCallLogModel(
          name: json['name'],
          type: json['type'],
          dateTime: json['dateTime'],
          duration: json['duration'],
          phoneNumber: json['phoneNumber'],
          simDisplayName: json['simDisplayName']);

  Map<String, dynamic> toJson() => {
        'name': name,
        'type': type,
        'dateTime': dateTime,
        'duration': duration,
        'phoneNumber': phoneNumber,
        'simDisplayName': simDisplayName
      };

  static List<Map<String, dynamic>> toJsonList(List<StoreCallLogModel> list) {
    return list.map((e) => e.toJson()).toList();
  }
}
