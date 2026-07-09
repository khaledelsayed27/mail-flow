import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/nexus_components/nexus_CircleCheckBox.dart';
import 'package:mail_flow/core/nexus_components/nexus_GradientColor_text.dart';
import 'package:mail_flow/core/nexus_components/nexus_elevated_button_container.dart';
import 'package:mail_flow/core/nexus_components/nexus_text_field.dart';
import 'package:mail_flow/core/routes.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final _key = GlobalKey<FormState>();
  bool _agreeBox = false;
  String _selectedName = '';
  String _selectedEmail = '';
  String _selectedPassword = '';
  String _selectedPasswordConfirmation = '';
  final TextEditingController _passwordController = TextEditingController();
  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSignUpSuccess) {
          _key.currentState!.reset();
          setState(() {
            _passwordController.clear();
            _agreeBox = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMesssage, Colors.lightGreen),
          );
        } else if (state is AuthSignUpFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMesssage, Colors.redAccent),
          );
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is AuthSignUpLoading,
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
                child: Column(
                  children: [
                    Image.asset('assets/images/Overlay_Logo.png'),
                    Text(
                      S.of(context).Create_your_account,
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
                          .Join_MailFlow_to_streamline_your_communtication,
                    ),
                    const SizedBox(height: 20),

                    Form(
                      key: _key,
                      child: Column(
                        children: [
                          NexusTextField(
                            title: S.of(context).Full_Name,
                            hintText: 'John Doe',
                            titlecolor: Colors.black,
                            prifixIcon: Icons.person,
                            onSaved: (newvalue) {
                              _selectedName = newvalue!;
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
                                return S
                                    .of(context)
                                    .Please_Enter_Your_Full_Name;
                              }

                              return null;
                            },
                          ),
                          const SizedBox(height: 10),
                          NexusTextField(
                            title: S.of(context).Email,
                            hintText: 'example@gmail.com',
                            titlecolor: Colors.black,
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
                          const SizedBox(height: 10),

                          NexusTextField(
                            title: S.of(context).Password,
                            controller: _passwordController,
                            hintText: '*********',
                            titlecolor: Colors.black,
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
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 226, 232, 240),
                                width: 1,
                              ),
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

                          NexusTextField(
                            title: S.of(context).Confirm_Password,
                            hintText: '*********',
                            titlecolor: Colors.black,
                            // S.of(context).Enter_password
                            prifixIcon: Icons.lock_outline,
                            onSaved: (newvalue) {
                              _selectedPasswordConfirmation = newvalue!;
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
                            validator: (value) {
                              if (value!.trim().isEmpty) {
                                return S
                                    .of(context)
                                    .Please_confirm_your_Password;
                              }
                              if (value.trim().isEmpty ||
                                  value != _passwordController.text) {
                                return S.of(context).passwords_do_not_match;
                              }

                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              NexusCircleCheckbox(
                                value: _agreeBox,
                                onChanged: (val) {
                                  setState(() {
                                    _agreeBox = val;
                                  });
                                },
                              ),
                              // Checkbox(
                              //   value: _agreeBox,
                              //   onChanged: (val) {
                              //     setState(() {
                              //       _agreeBox = val!;
                              //     });
                              //   },
                              // ),
                              SizedBox(width: 6),
                              MyStrings().buildSmallText(
                                S.of(context).I_agree_with,
                              ),
                              SizedBox(width: 4),
                              InkWell(
                                onTap: () {},
                                child: NexusGradientcolorText(
                                  text: S.of(context).Terms,
                                ),
                              ),
                              SizedBox(width: 4),
                              MyStrings().buildSmallText(S.of(context).and),
                              SizedBox(width: 4),
                              InkWell(
                                onTap: () {},
                                child: NexusGradientcolorText(
                                  text: S.of(context).Privacy_policy,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          NexusElevatedButtonContainer(
                            gradientColors:
                                _agreeBox
                                    ? [MyColors.myBlue, MyColors.myBlue]
                                    : [
                                      MyColors.myBlue.withValues(alpha: .6),
                                      MyColors.myBlue.withValues(alpha: .6),
                                    ],
                            onPressed:
                                _agreeBox
                                    ? () {
                                      if (_key.currentState!.validate()) {
                                        _key.currentState!.save();
                                        BlocProvider.of<AuthCubit>(
                                          context,
                                        ).uploadData(
                                          name: _selectedName,
                                          email: _selectedEmail,
                                          password: _selectedPassword,
                                          passwordconfirm:
                                              _selectedPasswordConfirmation,
                                        );
                                      }
                                    }
                                    : null,
                            label: S.of(context).Create_Account,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    Column(
                      children: [
                        MyStrings().buildSmallText(
                          S.of(context).Already_have_an_account,
                        ),
                        SizedBox(height: 10),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              authScreenRoute,
                            );
                          },
                          child: NexusGradientcolorText(
                            text: S.of(context).Log_in_to_MailFlow,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
