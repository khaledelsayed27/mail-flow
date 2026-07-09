class SignureSettingsModel {
  late String signure;

  SignureSettingsModel.fromjson(Map<String, dynamic> json) {
    signure = json['signature'] ?? '';
  }
}
