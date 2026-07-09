class MailConfigService {
  /// Detect IMAP & SMTP settings automatically
  static Map<String, dynamic> detectMailServers(String email, String password) {
    final domain = email.split('@').last.toLowerCase();

    switch (domain) {
      // Gmail
      case 'gmail.com':
        return {
          "email": email,
          "imap_host": "imap.gmail.com",
          "imap_port": 993,
          "imap_encryption": "ssl",

          "imap_username": email,
          "imap_password": password,

          "smtp_host": "smtp.gmail.com",
          "smtp_port": 456,
          "smtp_encryption": "ssl",

          "smtp_username": email,
          "smtp_password": password,
        };

      // Outlook / Hotmail
      case 'outlook.com':
      case 'hotmail.com':
      case 'live.com':
        return {
          "email": email,

          "imap_host": "outlook.office365.com",
          "imap_port": 993,
          "imap_encryption": "ssl",

          "imap_username": email,
          "imap_password": password,

          "smtp_host": "smtp.office365.com",
          "smtp_port": 456,
          "smtp_encryption": "ssl",

          "smtp_username": email,
          "smtp_password": password,
        };

      // Yahoo
      case 'yahoo.com':
        return {
          "email": email,

          "imap_host": "imap.mail.yahoo.com",
          "imap_port": 993,
          "imap_encryption": "ssl",

          "imap_username": email,
          "imap_password": password,

          "smtp_host": "smtp.mail.yahoo.com",
          "smtp_port": 456,
          "smtp_encryption": "ssl",

          "smtp_username": email,
          "smtp_password": password,
        };

      // Zoho
      case 'zoho.com':
        return {
          "email": email,

          "imap_host": "imap.zoho.com",
          "imap_port": 993,
          "imap_encryption": "ssl",

          "imap_username": email,
          "imap_password": password,

          "smtp_host": "smtp.zoho.com",
          "smtp_port": 456,
          "smtp_encryption": "ssl",

          "smtp_username": email,
          "smtp_password": password,
        };

      // Default custom domains
      default:
        return {
          "email": email,

          "imap_host": "imap.$domain",
          "imap_port": 993,
          "imap_encryption": "ssl",

          "imap_username": email,
          "imap_password": password,

          "smtp_host": "smtp.$domain",
          "smtp_port": 456,
          "smtp_encryption": "ssl",

          "smtp_username": email,
          "smtp_password": password,
        };
    }
  }
}
