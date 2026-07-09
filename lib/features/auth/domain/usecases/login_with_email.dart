import '../entities/email_password_credentials.dart';
import '../repositories/auth_repository.dart';

class LoginWithEmailUseCase {
  LoginWithEmailUseCase(this._authRepository);

  final AuthRepository _authRepository;

  Future<void> call(EmailPasswordCredentials credentials) {
    return _authRepository.loginWithEmail(credentials);
  }
}

