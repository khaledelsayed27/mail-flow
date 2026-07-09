import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/nexus_components/nexus_GradientColor_text.dart';
import 'package:mail_flow/core/nexus_components/nexus_elevated_button_container.dart';
import 'package:mail_flow/core/nexus_components/nexus_text_field.dart';
import 'package:mail_flow/core/provider/local_lang.dart';
import 'package:mail_flow/core/routes.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _key = GlobalKey<FormState>();
  String _selectedEmail = '';
  String _selectedPassword = '';
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _rememberMe = false;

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

  Widget buildForgetText(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, forgetPassScreenRoute);
      },
      child: NexusGradientcolorText(text: S.of(context).Forgot_Password),
    );
  }

  @override
  void initState() {
    super.initState();
    _loadRememberMe();
  }

  _loadRememberMe() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _rememberMe = prefs.getBool('rememberMe') ?? false;
      if (_rememberMe) {
        _emailController.text = prefs.getString('email') ?? '';
        _passwordController.text = prefs.getString('pass') ?? '';
      }
    });
  }

  _handleRememberMe(bool? value) async {
    setState(() {
      _rememberMe = value ?? false;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (!_rememberMe) {
      await prefs.remove('rememberMe');
      await prefs.remove('email');
      await prefs.remove('pass');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) async {
        if (state is AuthLogInSuccess) {
          if (_rememberMe) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setBool('rememberMe', true);
            await prefs.setString('email', _emailController.text);
            await prefs.setString('pass', _passwordController.text);
          }

          //BlocProvider.of<AuthCubit>(context).meDataGet();
          // BlocProvider.of<AuthCubit>(context).sendMailConfigToApi();
          Navigator.pushReplacementNamed(context, configScreenRoute);
        } else if (state is AuthLogInFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMesssage, Colors.redAccent),
          );
        }
        if (state is AuthLogInGoogleSuccess) {
          Navigator.pushReplacementNamed(context, homeScreenRoute);
        } else if (state is AuthLogInGoogleFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMesssage, Colors.redAccent),
          );
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is AuthLogInLoading,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/Background.png',
                    ), // your image path
                    fit: BoxFit.cover, // makes image fill the screen
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Image.asset('assets/images/mailFlow_Logo.png'),
                      Image.asset('assets/images/mail_String.png'),
                      Text(
                        S.of(context).Welcome_Back,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                        maxLines: 2,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      MyStrings().buildSmallText(
                        S
                            .of(context)
                            .Enter_your_credentials_to_access_your_account,
                      ),
                      const SizedBox(height: 20),

                      Form(
                        key: _key,
                        child: Column(
                          children: [
                            NexusTextField(
                              controller: _emailController,
                              title: S.of(context).Email,
                              titlecolor: Colors.black,
                              hintText: 'example@gmail.com',
                              prifixIcon: Icons.email_outlined,
                              onSaved: (newvalue) {
                                _selectedEmail = newvalue!;
                              },
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              keyboard: TextInputType.emailAddress,
                              validator: (value) {
                                if (value!.trim().isEmpty) {
                                  return S
                                      .of(context)
                                      .Please_Enter_Email_Address;
                                }
                                if (!RegExp(emailValidation).hasMatch(value)) {
                                  return S.of(context).Invalid_Email_Address;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 10),

                            NexusTextField(
                              controller: _passwordController,
                              title: S.of(context).Password,
                              titlecolor: Colors.black,
                              //  S.of(context).Password
                              hintText: '*********',
                              // S.of(context).Enter_password
                              prifixIcon: Icons.lock_outline,
                              onSaved: (newvalue) {
                                _selectedPassword = newvalue!;
                              },
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              validator: (value) {
                                if (value!.trim().isEmpty) {
                                  return S.of(context).Please_Enter_Password;
                                }

                                return null;
                              },
                            ),
                            const SizedBox(height: 10),

                            Row(
                              children: [
                                Switch(
                                  value: _rememberMe,
                                  onChanged: _handleRememberMe,

                                  activeColor:
                                      Colors.white, // thumb color when ON
                                  inactiveThumbColor: Colors.white,
                                  trackOutlineColor: WidgetStateProperty.all(
                                    Colors.transparent,
                                  ),
                                  activeTrackColor: Color.fromARGB(
                                    255,
                                    94,
                                    181,
                                    235,
                                  ),
                                  inactiveTrackColor: Color(0xFFBEE3FA),
                                ),
                                // Checkbox(
                                //   value: _rememberMe,
                                //   onChanged: (sas) {},
                                //   // _handleRememberMe
                                // ),
                                SizedBox(width: 6),
                                MyStrings().buildSmallText(
                                  S.of(context).Remember_me,
                                ),
                                // const Spacer(),
                                // buildForgetText(context),
                              ],
                            ),
                            const SizedBox(height: 20),

                            NexusElevatedButtonContainer(
                              onPressed: () {
                                if (_key.currentState!.validate()) {
                                  _key.currentState!.save();
                                  BlocProvider.of<AuthCubit>(context).userLogIn(
                                    email: _selectedEmail,
                                    password: _selectedPassword,
                                  );
                                }
                              },
                              label: S.of(context).Sign_in,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: GestureDetector(
                          onTap: () async {
                            await BlocProvider.of<AuthCubit>(
                              context,
                            ).loginWithGoogle();
                          },

                          child: Container(
                            height: 52,

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(8),

                              border: Border.all(color: Colors.grey.shade300),
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [
                                Image.asset(
                                  'assets/images/google_icon.png',
                                  width: 20,
                                  height: 20,
                                ),

                                SizedBox(width: 12),

                                Text(
                                  S.of(context).Continue_with_Google,

                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,

                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: GestureDetector(
                          onTap: () async {
                            await BlocProvider.of<AuthCubit>(
                              context,
                            ).loginWithMicrosoft();
                          },

                          child: Container(
                            height: 52,

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(8),

                              border: Border.all(color: Colors.grey.shade300),
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [
                                Image.asset(
                                  'assets/images/microsoft_icon.png',
                                  width: 20,
                                  height: 20,
                                ),

                                SizedBox(width: 12),

                                Text(
                                  S.of(context).Continue_with_Microsoft,

                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,

                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MyStrings().buildSmallText(
                            S.of(context).Dont_have_an_account_yet,
                          ),
                          SizedBox(width: 5),
                          buildSignUpText(context),
                        ],
                      ),

                      SizedBox(height: 40),

                      IconButton(
                        tooltip: 'Change language',
                        icon: const Icon(Icons.language_outlined),
                        onPressed: () => _showLanguageDialog(context),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildSignUpText(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, createaccountScreenRoute);
      },
      child: NexusGradientcolorText(text: S.of(context).Sign_up),
    );
  }
}
