class NotificationSettingsModel {
  late bool push;
  late bool email;
  late bool sound;

  late bool newemail;
  late bool mentions;
  late bool scheduledEmailSent;
  late bool spamDetected;

  late bool enabledQuietHours;
  late String fromTime;
  late String toTime;

  NotificationSettingsModel.fromjson(Map<String, dynamic> json) {
    final channels = json['channels'] ?? {};
    final events = json['events'] ?? {};
    final quietHours = json['quiet_hours'] ?? {};

    push = channels['push'] ?? false;
    email = channels['email'] ?? false;
    sound = channels['sound'] ?? false;

    newemail = events['new_email'] ?? false;
    mentions = events['mentions'] ?? false;
    scheduledEmailSent = events['scheduled_email_sent'] ?? false;
    spamDetected = events['spam_detected'] ?? false;

    enabledQuietHours = quietHours['enabled'] ?? false;
    fromTime = quietHours['from'] ?? '';
    toTime = quietHours['to'] ?? '';
  }
}
