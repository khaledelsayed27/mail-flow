import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/nexus_components/nexus_elevated_button.dart';
import 'package:mail_flow/core/nexus_components/nexus_text_field.dart';
import 'package:mail_flow/core/routes.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class ConfigScreen extends StatefulWidget {
  const ConfigScreen({super.key});

  @override
  State<ConfigScreen> createState() => _ConfigScreenState();
}

class _ConfigScreenState extends State<ConfigScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController imapHostController = TextEditingController();
  final TextEditingController imapPortController = TextEditingController();
  final TextEditingController imapUserController = TextEditingController();
  final TextEditingController imapPasswordController = TextEditingController();

  final TextEditingController smtpHostController = TextEditingController();
  final TextEditingController smtpPortController = TextEditingController();
  final TextEditingController smtpUserController = TextEditingController();
  final TextEditingController smtpPasswordController = TextEditingController();

  String imapEncryption = 'ssl';
  String smtpEncryption = 'tls';

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthForgetPassSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMesssage, Colors.redAccent),
          );
          Navigator.pushReplacementNamed(context, homeScreenRoute);
        } else if (state is AuthForgetPassFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMesssage, Colors.redAccent),
          );
        }
        if (state is AuthLogInSuccess) {
          Navigator.pushReplacementNamed(context, authScreenRoute);
        } else if (state is AuthLogInFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMesssage, Colors.redAccent),
          );
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is AuthForgetPassLoading,
          child: Scaffold(
            backgroundColor: const Color(0xffF4F6FA),
            appBar: AppBar(
              backgroundColor: const Color(0xffF4F6FA),
              toolbarHeight: 72,
              actions: [
                SizedBox(width: 5),
                TextButton.icon(
                  label: Text(
                    S.of(context).Logout,
                    style: TextStyle(color: Colors.redAccent),
                  ),
                  onPressed: () {
                    final String token =
                        BlocProvider.of<AuthCubit>(context).token;

                    BlocProvider.of<AuthCubit>(
                      context,
                    ).authLogOut(token: token);
                  },
                  icon: Icon(Icons.logout, color: Colors.redAccent),
                ),
                SizedBox(width: 5),
              ],
              elevation: 0,
            ),
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 430),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              color: MyColors.myBlue,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.alternate_email_rounded,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),

                          const SizedBox(height: 10),

                          const Text(
                            'MailFlow',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: MyColors.myBlue,
                            ),
                          ),

                          const SizedBox(height: 24),

                          const Text(
                            'Connect your mailbox',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 8),

                          Text(
                            'Enter your IMAP and SMTP settings to start sending and receiving emails.',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 28),

                          NexusTextField(
                            title: 'Email Address',
                            controller: emailController,
                            hintText: 'e.g. user@mailprovider.com',
                            prifixIcon: Icons.email_outlined,
                            fillColor: Colors.white,
                            filled: true,
                            borderColor: Colors.grey.shade300,
                          ),

                          const SizedBox(height: 30),

                          /// IMAP
                          _buildSectionTitle(
                            icon: Icons.storage_rounded,
                            title: 'IMAP Settings',
                            subtitle: 'Incoming mail server configuration',
                          ),

                          const SizedBox(height: 20),

                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: NexusTextField(
                                  title: 'IMAP Host',
                                  controller: imapHostController,
                                  hintText: 'e.g. imap.mailprovider.com',
                                  fillColor: Colors.white,
                                  filled: true,
                                  borderColor: Colors.grey.shade300,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: NexusTextField(
                                  title: 'Port',
                                  controller: imapPortController,
                                  keyboard: TextInputType.number,
                                  fillColor: Colors.white,
                                  filled: true,
                                  borderColor: Colors.grey.shade300,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Encryption',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ),

                          const SizedBox(height: 6),

                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: imapEncryption,
                                isExpanded: true,
                                items:
                                    ['ssl', 'tls']
                                        .map(
                                          (e) => DropdownMenuItem(
                                            value: e,
                                            child: Text(e),
                                          ),
                                        )
                                        .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    imapEncryption = value!;
                                  });
                                },
                              ),
                            ),
                          ),

                          NexusTextField(
                            title: 'Username',
                            controller: imapUserController,
                            hintText: 'e.g. user@mailprovider.com',
                            prifixIcon: Icons.email_outlined,
                            fillColor: Colors.white,
                            filled: true,
                            borderColor: Colors.grey.shade300,
                          ),

                          NexusTextField(
                            title: 'Password',
                            controller: imapPasswordController,
                            hintText: 'Enter your password',
                            prifixIcon: Icons.lock_outline,
                            suffixIcon: Icons.visibility_off_outlined,
                            obsecureText: true,
                            fillColor: Colors.white,
                            filled: true,
                            borderColor: Colors.grey.shade300,
                          ),

                          const SizedBox(height: 30),

                          Divider(color: Colors.grey.shade300),

                          const SizedBox(height: 30),

                          /// SMTP
                          _buildSectionTitle(
                            icon: Icons.outbox_outlined,
                            title: 'SMTP Settings',
                            subtitle: 'Outgoing mail server configuration',
                          ),

                          const SizedBox(height: 20),

                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: NexusTextField(
                                  title: 'SMTP Host',
                                  controller: smtpHostController,
                                  hintText: 'e.g. smtp.mailprovider.com',
                                  fillColor: Colors.white,
                                  filled: true,
                                  borderColor: Colors.grey.shade300,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: NexusTextField(
                                  title: 'Port',
                                  controller: smtpPortController,
                                  keyboard: TextInputType.number,
                                  fillColor: Colors.white,
                                  filled: true,
                                  borderColor: Colors.grey.shade300,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Encryption',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ),

                          const SizedBox(height: 6),

                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: smtpEncryption,
                                isExpanded: true,
                                items:
                                    ['ssl', 'tls']
                                        .map(
                                          (e) => DropdownMenuItem(
                                            value: e,
                                            child: Text(e),
                                          ),
                                        )
                                        .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    smtpEncryption = value!;
                                  });
                                },
                              ),
                            ),
                          ),

                          NexusTextField(
                            title: 'Username',
                            controller: smtpUserController,
                            hintText: 'e.g. user@mailprovider.com',
                            prifixIcon: Icons.email_outlined,
                            fillColor: Colors.white,
                            filled: true,
                            borderColor: Colors.grey.shade300,
                          ),

                          NexusTextField(
                            title: 'Password',
                            controller: smtpPasswordController,
                            hintText: 'Enter your password',
                            prifixIcon: Icons.lock_outline,
                            suffixIcon: Icons.visibility_off_outlined,
                            obsecureText: true,
                            fillColor: Colors.white,
                            filled: true,
                            borderColor: Colors.grey.shade300,
                          ),

                          const SizedBox(height: 32),

                          SizedBox(
                            width: double.infinity,
                            child: NexusElevatedButton(
                              label: 'Connect Mailbox',
                              fontsize: 16,
                              borderRadius: 10,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _formKey.currentState!.save();
                                  final String token =
                                      BlocProvider.of<AuthCubit>(context).token;

                                  BlocProvider.of<AuthCubit>(
                                    context,
                                  ).sendMailConfigToApi(
                                    email: emailController.text,
                                    imaphost: imapHostController.text,
                                    imapport: imapPortController.text,
                                    imapencryption: imapEncryption,
                                    imapusername: imapUserController.text,
                                    imappassword: imapPasswordController.text,
                                    smtphost: smtpHostController.text,
                                    smtpport: smtpPortController.text,
                                    smtpencryption: smtpEncryption,
                                    smtpusername: smtpUserController.text,
                                    smtppassword: smtpPasswordController.text,
                                  );

                                  BlocProvider.of<AuthCubit>(
                                    context,
                                  ).userInfoSettingsGet(token: token);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: MyColors.myBlue.withValues(alpha: .1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: MyColors.myBlue, size: 22),
        ),

        const SizedBox(width: 12),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),

            const SizedBox(height: 2),

            Text(
              subtitle,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
          ],
        ),
      ],
    );
  }
}
