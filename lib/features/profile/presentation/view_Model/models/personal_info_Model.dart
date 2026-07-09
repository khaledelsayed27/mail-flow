class PersonalInfoModel {
  late String displayName;
  late String email;

  PersonalInfoModel.fromjson(Map<String, dynamic> json) {
    displayName = json['display_name'] ?? '';
    email = json['email'] ?? '';
  }
}
