class UserInfoModel {
  late String name;
  late String email;
  late String provider;

  UserInfoModel.fromjson(Map<String, dynamic> json) {
    name = json['name'] ?? '';
    email = json['email'] ?? '';
    provider = json['provider'] ?? '';
  }
}
