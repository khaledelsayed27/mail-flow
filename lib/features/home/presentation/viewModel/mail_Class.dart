class EmailModel {
  final int id;
  final String senderName;
  final String senderEmail;
  final String subject;
  final String snippet;
  final DateTime timestamp;
  final bool isRead;

  EmailModel({
    required this.id,
    required this.senderName,
    required this.senderEmail,
    required this.subject,
    required this.snippet,
    required this.timestamp,
    required this.isRead,
  });

  factory EmailModel.fromJson(Map<String, dynamic> json) {
    final sender = json['sender'] ?? '';

    String name = '';
    String email = '';

    final regex = RegExp(r'^(.*)<(.+)>$');

    if (regex.hasMatch(sender)) {
      final match = regex.firstMatch(sender);

      name = match?.group(1)?.trim() ?? '';
      email = match?.group(2)?.trim() ?? '';
    } else {
      email = sender;
    }

    return EmailModel(
      id: json['id'] ?? 0,
      senderName: name,
      senderEmail: email,
      subject: json['subject'] ?? '',
      snippet: json['snippet'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
      isRead: json['is_read'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender_name': senderName,
      'sender_email': senderEmail,
      'subject': subject,
      'snippet': snippet,
      'timestamp': timestamp.toIso8601String(),
      'is_read': isRead,
    };
  }

  static List<EmailModel> fromList(List<dynamic> list) {
    return list.map((e) => EmailModel.fromJson(e)).toList();
  }
}

class EmailSingleModel {
  final int id;
  final String senderName;
  final String senderEmail;
  final String subject;
  final String snippet;
  final DateTime timestamp;
  final bool isRead;
  final String body;
  final String folder;
  final bool isStarred;
  final DateTime? snoozedUntil;
  final bool isDraft;
  final DateTime? scheduledSendAt;
  final String? scheduleStatus;
  final List<String> to;
  final List<String> cc;
  final List<String> bcc;
  final String provider;
  final String externalId;
  final List<dynamic> attachments;

  EmailSingleModel({
    required this.id,
    required this.senderName,
    required this.senderEmail,
    required this.subject,
    required this.snippet,
    required this.timestamp,
    required this.isRead,
    required this.body,
    required this.folder,
    required this.isStarred,
    this.snoozedUntil,
    required this.isDraft,
    this.scheduledSendAt,
    this.scheduleStatus,
    required this.to,
    required this.cc,
    required this.bcc,
    required this.provider,
    required this.externalId,
    required this.attachments,
  });

  factory EmailSingleModel.fromJson(Map<String, dynamic> json) {
    final sender = json['sender'] ?? '';

    String name = '';
    String email = '';

    final regex = RegExp(r'^(.*)<(.+)>$');

    if (regex.hasMatch(sender)) {
      final match = regex.firstMatch(sender);

      name = match?.group(1)?.trim() ?? '';
      email = match?.group(2)?.trim() ?? '';
    } else {
      email = sender;
    }

    return EmailSingleModel(
      id: json['id'] ?? 0,
      senderName: name,
      senderEmail: email,
      subject: json['subject'] ?? '',
      snippet: json['snippet'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
      isRead: json['is_read'] ?? false,
      body: json['body'] ?? '',
      folder: json['folder'] ?? '',
      isStarred: json['is_starred'] ?? false,
      snoozedUntil:
          json['snoozed_until'] != null
              ? DateTime.parse(json['snoozed_until'])
              : null,
      isDraft: json['is_draft'] ?? false,
      scheduledSendAt:
          json['scheduled_send_at'] != null
              ? DateTime.parse(json['scheduled_send_at'])
              : null,
      scheduleStatus: json['schedule_status'],
      to: List<String>.from(json['to'] ?? []),
      cc: List<String>.from(json['cc'] ?? []),
      bcc: List<String>.from(json['bcc'] ?? []),
      provider: json['provider'] ?? '',
      externalId: json['external_id'] ?? '',
      attachments: List<dynamic>.from(json['attachments'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender_name': senderName,
      'sender_email': senderEmail,
      'subject': subject,
      'snippet': snippet,
      'timestamp': timestamp.toIso8601String(),
      'is_read': isRead,
      'body': body,
      'folder': folder,
      'is_starred': isStarred,
      'snoozed_until': snoozedUntil?.toIso8601String(),
      'is_draft': isDraft,
      'scheduled_send_at': scheduledSendAt?.toIso8601String(),
      'schedule_status': scheduleStatus,
      'to': to,
      'cc': cc,
      'bcc': bcc,
      'provider': provider,
      'external_id': externalId,
      'attachments': attachments,
    };
  }

  static List<EmailModel> fromList(List<dynamic> list) {
    return list.map((e) => EmailModel.fromJson(e)).toList();
  }
}
