import '../../domain/entities/email_password_credentials.dart';
import '../../domain/repositories/auth_repository.dart';

/// Temporary implementation until a real backend is wired.
class MockAuthRepository implements AuthRepository {
  @override
  Future<void> loginWithEmail(EmailPasswordCredentials credentials) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));

    // Simple deterministic failure to let the UI show an error.
    if (credentials.email.trim().toLowerCase() == 'fail@example.com') {
      throw Exception('Invalid email or password.');
    }
  }
}

