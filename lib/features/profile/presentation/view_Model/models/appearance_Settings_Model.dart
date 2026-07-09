class AppearanceSettingsModel {
  late bool darkMode;
  late String language;

  AppearanceSettingsModel.fromjson(Map<String, dynamic> json) {
    darkMode = json['dark_mode'] ?? false;
    language = json['language'] ?? 'en';
  }
}
