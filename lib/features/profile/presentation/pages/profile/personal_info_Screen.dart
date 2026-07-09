import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/nexus_components/nexus_elevated_button_container.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings%20_card.dart';
import 'package:mail_flow/core/nexus_components/nexus_text_field.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/profile_settings_cubit/profile_settings_cubit.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _key = GlobalKey<FormState>();
  String _displayName = '';
  String _email = '';
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  @override
  void initState() {
    super.initState();
    final String token = BlocProvider.of<AuthCubit>(context).token;

    BlocProvider.of<ProfileSettingsCubit>(
      context,
    ).personalInfoSettingsGet(token: token);
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocConsumer<ProfileSettingsCubit, ProfileSettingsState>(
      listener: (context, state) {
        if (state is ProfileSettingsGetSuccess) {
          setState(() {
            final profileSettings = state.personalInfo;

            _displayName = profileSettings.displayName;
            _email = profileSettings.email;
            _nameController.text = profileSettings.displayName;
            _emailController.text = profileSettings.email;
          });
        }
        if (state is ProfileSettingsGetFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMessage, Colors.redAccent),
          );
        }
        if (state is ProfileSettingsUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMessage, Colors.green),
          );
        } else if (state is ProfileSettingsUpdateFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMessage, Colors.redAccent),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: colors.backgroundColor,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: colors.backgroundColor,
            foregroundColor: colors.titleColor,
            title: const Text(
              "Personal Information",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: Form(
            key: _key,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SizedBox(height: 20),
                NexusSettingsCard(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: NexusTextField(
                        title: 'Display Name',
                        controller: _nameController,
                        titlecolor: Colors.black,
                        hintText: 'John Due',
                        onSaved: (newvalue) {
                          _displayName = newvalue!;
                        },
                        filled: true,
                        fillColor: const Color.fromARGB(255, 246, 243, 242),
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
                            return 'Please Enter Display Name';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: NexusTextField(
                        title: 'Email Address',
                        controller: _emailController,
                        titlecolor: Colors.black,
                        //  S.of(context).Password
                        hintText: 'example@gmail.com',
                        // S.of(context).Enter_password
                        suffixIcon: Icons.lock_outline,
                        onSaved: (newvalue) {
                          _email = newvalue!;
                        },
                        filled: true,
                        fillColor: const Color.fromARGB(255, 246, 243, 242),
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
                            return 'Please Enter Email Address';
                          }

                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 25),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: BlocBuilder<
                        ProfileSettingsCubit,
                        ProfileSettingsState
                      >(
                        builder: (context, state) {
                          if (state is ProfileSettingsUpdateLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return NexusElevatedButtonContainer(
                            onPressed: () {
                              if (_key.currentState!.validate()) {
                                _key.currentState!.save();
                                final String token =
                                    BlocProvider.of<AuthCubit>(context).token;
                                BlocProvider.of<ProfileSettingsCubit>(
                                  context,
                                ).personalInfoSettingsUpdate(
                                  token: token,
                                  displayName: _displayName,
                                  email: _email,
                                );
                              }
                            },
                            label: 'Save Changes',
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
