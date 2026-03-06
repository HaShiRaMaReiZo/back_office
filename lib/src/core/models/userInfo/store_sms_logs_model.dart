class StoreSMSLogModel {
  late String type;
  late String phoneNumber;
  late String name;
  late String content;
  late String dateTime;

  StoreSMSLogModel(
      {required this.type,
      required this.phoneNumber,
      required this.name,
      required this.content,
      required this.dateTime});

  factory StoreSMSLogModel.fromJson(Map<String, dynamic> json) =>
      StoreSMSLogModel(
          type: json['type'],
          phoneNumber: json['phoneNumber'],
          name: json['name'],
          content: json['content'],
          dateTime: json['dateTime']);

  Map<String, dynamic> toJson() => {
        'type': type,
        'phoneNumber': phoneNumber,
        'name': name,
        'content': content,
        'dateTime': dateTime
      };

  static List<Map<String, dynamic>> toJsonList(List<StoreSMSLogModel> list) {
    return list.map((e) => e.toJson()).toList();
  }
}
