class StorageSettingsModel {
  late bool autoEmptyTrash;

  StorageSettingsModel.fromjson(Map<String, dynamic> json) {
    autoEmptyTrash = json['auto_empty_trash'] ?? false;
  }
}
