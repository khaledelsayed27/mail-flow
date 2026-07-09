class ReadingPreferencesModel {
  late bool autoMark;
  late bool showSnippets;
  late bool readReceipts;

  ReadingPreferencesModel.fromjson(Map<String, dynamic> json) {
    autoMark = json['auto_mark_as_read'] ?? false;
    showSnippets = json['show_snippets'] ?? false;
    readReceipts = json['read_receipts'] ?? false;
  }
}
