import '../entities/email_password_credentials.dart';

abstract class AuthRepository {
  Future<void> loginWithEmail(EmailPasswordCredentials credentials);
}

