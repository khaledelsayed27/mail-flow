import 'package:flutter/material.dart';

import '../../domain/entities/email_password_credentials.dart';
import '../../domain/usecases/login_with_email.dart';

class LoginViewModel extends ChangeNotifier {
  LoginViewModel({required LoginWithEmailUseCase loginWithEmail})
      : _loginWithEmail = loginWithEmail;

  final LoginWithEmailUseCase _loginWithEmail;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool rememberMe = false;
  bool obscurePassword = true;
  bool isLoading = false;
  String? errorMessage;

  void setRememberMe(bool value) {
    rememberMe = value;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void emailChanged(String value) {
    errorMessage = null;
    // Keep it lightweight; the validation happens on submit.
    notifyListeners();
  }

  void passwordChanged(String value) {
    errorMessage = null;
    notifyListeners();
  }

  Future<void> submit() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty) {
      errorMessage = 'Email is required.';
      notifyListeners();
      return;
    }
    if (password.isEmpty) {
      errorMessage = 'Password is required.';
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _loginWithEmail(
        EmailPasswordCredentials(
          email: email,
          password: password,
          rememberMe: rememberMe,
        ),
      );
      // In a real app you would navigate to the next screen here.
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

