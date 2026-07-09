import 'package:flutter/material.dart';

import 'package:mail_flow/core/provider/local_lang.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:provider/provider.dart';

import '../viewmodels/login_view_model.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.viewModel});

  /// Allows injecting a different ViewModel (useful for testing).
  final LoginViewModel viewModel;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final LoginViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = widget.viewModel;
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  Future<void> _showLanguageDialog(BuildContext context) async {
    final localeProvider = context.read<LocaleProvider>();
    final supportedLocales = S.delegate.supportedLocales;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Language'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children:
                  supportedLocales.map((locale) {
                    final isSelected =
                        localeProvider.locale.languageCode ==
                        locale.languageCode;
                    return ListTile(
                      title: Text(_languageLabel(locale)),
                      trailing:
                          isSelected
                              ? const Icon(Icons.check)
                              : const SizedBox.shrink(),
                      onTap: () async {
                        await localeProvider.setLocale(locale);
                        if (dialogContext.mounted) {
                          Navigator.of(dialogContext).pop();
                        }
                      },
                    );
                  }).toList(),
            ),
          ),
        );
      },
    );
  }

  String _languageLabel(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      case 'ar':
        return 'العربية';
      default:
        return locale.languageCode;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth < 420 ? 20.0 : 32.0;
            final maxCardWidth = constraints.maxWidth < 520 ? 420.0 : 480.0;

            return Stack(
              children: [
                SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 24,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 48,
                    ),
                    child: AnimatedBuilder(
                      animation: _vm,
                      builder: (context, _) {
                        return Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: maxCardWidth),
                            child: SizedBox(
                              width: double.infinity,
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Align(
                                      alignment: Alignment.center,
                                      child: _Branding(theme: theme),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Welcome Back',
                                      style: theme.textTheme.headlineMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: const Color(0xFF0D1B2A),
                                          ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Enter your credentials to access your account',
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: const Color(0xFF5A6B7B),
                                          ),
                                    ),
                                    const SizedBox(height: 22),
                                    _EmailField(viewModel: _vm),
                                    const SizedBox(height: 14),
                                    _PasswordField(viewModel: _vm),
                                    const SizedBox(height: 6),
                                    _RememberAndForgot(viewModel: _vm),
                                    const SizedBox(height: 18),
                                    _SignInButton(viewModel: _vm),
                                    const SizedBox(height: 16),
                                    const _DividerWithText(
                                      text: 'OR CONTINUE WITH',
                                    ),
                                    const SizedBox(height: 14),
                                    _GoogleButton(),
                                    const SizedBox(height: 18),
                                    _SignUpPrompt(),
                                    const SizedBox(height: 30),
                                    IconButton(
                                      tooltip: 'Change language',
                                      icon: const Icon(Icons.language_outlined),
                                      onPressed:
                                          () => _showLanguageDialog(context),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Consumer<LocaleProvider>(
                    builder: (context, localeProvider, _) {
                      const options = [Locale('en'), Locale('ar')];
                      final currentLanguageCode =
                          localeProvider.locale.languageCode;

                      return PopupMenuButton<Locale>(
                        tooltip: 'Change language',
                        icon: const Icon(
                          Icons.language_outlined,
                          color: Color(0xFF0A84FF),
                        ),
                        onSelected:
                            (locale) => localeProvider.setLocale(locale),
                        itemBuilder: (context) {
                          String languageLabel(Locale locale) {
                            switch (locale.languageCode) {
                              case 'ar':
                                return 'العربية';
                              case 'en':
                              default:
                                return 'English';
                            }
                          }

                          return options.map((locale) {
                            final isSelected =
                                locale.languageCode == currentLanguageCode;
                            return PopupMenuItem<Locale>(
                              value: locale,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(languageLabel(locale)),
                                  if (isSelected) ...[
                                    const SizedBox(width: 8),
                                    const Icon(Icons.check, size: 16),
                                  ],
                                ],
                              ),
                            );
                          }).toList();
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Branding extends StatelessWidget {
  const _Branding({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CircleAvatar(
          radius: 18,
          backgroundColor: Color(0xFF0A84FF),
          child: Icon(Icons.mail_outline, color: Colors.white, size: 18),
        ),
        const SizedBox(height: 10),
        Text(
          'MainFlow',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0D1B2A),
          ),
        ),
      ],
    );
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField({required this.viewModel});

  final LoginViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: viewModel.emailController,
      keyboardType: TextInputType.emailAddress,
      onChanged: viewModel.emailChanged,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        hintText: 'name@company.com',
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: const Color(0xFFE0E7EF)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: const Color(0xFFE0E7EF)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0A84FF), width: 1.5),
        ),
        prefixIcon: const Icon(Icons.mail_outline, color: Color(0xFF718096)),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE53E3E)),
        ),
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField({required this.viewModel});

  final LoginViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: viewModel.passwordController,
      obscureText: viewModel.obscurePassword,
      onChanged: viewModel.passwordChanged,
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        hintText: '••••••••',
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: const Color(0xFFE0E7EF)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: const Color(0xFFE0E7EF)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0A84FF), width: 1.5),
        ),
        prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF718096)),
        suffixIcon: IconButton(
          onPressed: viewModel.togglePasswordVisibility,
          icon: Icon(
            viewModel.obscurePassword ? Icons.visibility_off : Icons.visibility,
            color: const Color(0xFF718096),
          ),
        ),
      ),
    );
  }
}

class _RememberAndForgot extends StatelessWidget {
  const _RememberAndForgot({required this.viewModel});

  final LoginViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Switch.adaptive(
          value: viewModel.rememberMe,
          onChanged: viewModel.setRememberMe,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            'Remember me',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: const Color(0xFF0D1B2A)),
          ),
        ),
        TextButton(
          onPressed: () {
            // Placeholder behaviour.
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Forgot password tapped.')),
            );
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            foregroundColor: const Color(0xFF0A84FF),
          ),
          child: const Text('Forgot password?'),
        ),
      ],
    );
  }
}

class _SignInButton extends StatelessWidget {
  const _SignInButton({required this.viewModel});

  final LoginViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final isLoading = viewModel.isLoading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: isLoading ? null : viewModel.submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0A84FF),
              foregroundColor: Colors.white,
              disabledBackgroundColor: const Color(
                0xFF0A84FF,
              ).withValues(alpha: 0.6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child:
                isLoading
                    ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(Colors.white),
                      ),
                    )
                    : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Sign In'),
                        SizedBox(width: 10),
                        Icon(Icons.arrow_forward),
                      ],
                    ),
          ),
        ),
        if (viewModel.errorMessage != null) ...[
          const SizedBox(height: 10),
          Text(
            viewModel.errorMessage!,
            style: const TextStyle(color: Color(0xFFE53E3E)),
          ),
        ],
      ],
    );
  }
}

class _DividerWithText extends StatelessWidget {
  const _DividerWithText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            height: 1,
            color: const Color(0xFFE0E7EF),
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: const Color(0xFF5A6B7B),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            height: 1,
            color: const Color(0xFFE0E7EF),
            thickness: 1,
          ),
        ),
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Continue with Google tapped.')),
        );
      },
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0D1B2A),
        side: const BorderSide(color: Color(0xFFE0E7EF)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                'G',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF4285F4),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'Continue with Google',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _SignUpPrompt extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            "Don't have an account? ",
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: const Color(0xFF5A6B7B)),
          ),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Sign Up tapped.')));
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              foregroundColor: const Color(0xFF0A84FF),
            ),
            child: const Text(
              'Sign Up',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
