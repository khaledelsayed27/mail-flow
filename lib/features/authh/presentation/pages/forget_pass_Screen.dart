import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/nexus_components/nexus_GradientColor_text.dart';
import 'package:mail_flow/core/nexus_components/nexus_elevated_button_container.dart';
import 'package:mail_flow/core/nexus_components/nexus_text_field.dart';
import 'package:mail_flow/core/routes.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';

class ForgetPassScreen extends StatefulWidget {
  const ForgetPassScreen({super.key});

  @override
  State<ForgetPassScreen> createState() => _ForgetPassScreenState();
}

class _ForgetPassScreenState extends State<ForgetPassScreen> {
  final _key = GlobalKey<FormState>();
  String _selectedEmail = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * .1),
              Image.asset('assets/images/Overlay_Logo.png'),
              Text(
                'Forget Password ?',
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
                'Enter your e-mail to reset your password',
              ),
              const SizedBox(height: 20),

              Form(
                key: _key,
                child: Column(
                  children: [
                    NexusTextField(
                      title: S.of(context).Email_Address,
                      hintText: S.of(context).Enter_Your_Email,
                      titlecolor: Colors.black,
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
                        borderSide: BorderSide(
                          color: const Color.fromARGB(255, 226, 232, 240),
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      keyboard: TextInputType.emailAddress,
                      validator: (value) {
                        if (value!.trim().isEmpty) {
                          return S.of(context).Please_Enter_Email_Address;
                        }
                        if (!RegExp(emailValidation).hasMatch(value)) {
                          return S.of(context).Invalid_Email_Address;
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 30),
                    NexusElevatedButtonContainer(
                      onPressed: () {
                        if (_key.currentState!.validate()) {
                          _key.currentState!.save();

                          BlocProvider.of<AuthCubit>(
                            context,
                          ).forgetUserPassword(email: _selectedEmail);
                        }
                      },
                      label: S.of(context).Send,
                    ),
                    const SizedBox(height: 40),
                    buildBackToSignInText(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBackToSignInText(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, authScreenRoute);
      },
      child: NexusGradientcolorText(text: S.of(context).Log_in_to_MailFlow),
    );
  }
}
