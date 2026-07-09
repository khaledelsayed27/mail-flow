class SendingPrefsModel {
  late int undoSendDelay;
  late bool defaultReply;
  late int emailsPerPage;

  SendingPrefsModel.fromjson(Map<String, dynamic> json) {
    undoSendDelay = json['undo_send_delay'] ?? 5;
    defaultReply = json['default_reply_all'] ?? false;
    emailsPerPage = json['emails_per_page'] ?? 10;
  }
}
