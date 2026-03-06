class StoreContactModel {
  late String displayName;
  late String phoneNumber;
  late String email;

  StoreContactModel(
      {required this.displayName,
      required this.phoneNumber,
      required this.email});

  factory StoreContactModel.fromJson(Map<String, dynamic> json) =>
      StoreContactModel(
          displayName: json['name'] ?? "",
          phoneNumber: json['phoneNumber'] ?? "",
          email: json['email'] ?? "");

  Map<String, dynamic> toJson() =>
      {'name': displayName, 'phoneNumber': phoneNumber, 'email': email};

  static List<Map<String, dynamic>> toJsonList(List<StoreContactModel> list) {
    return list.map((e) => e.toJson()).toList();
  }
}
