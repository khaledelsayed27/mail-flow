import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings%20_card.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings_switch.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/sending_prefs_cubit/sending_prefs_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';

class SendingPrefsScreen extends StatefulWidget {
  const SendingPrefsScreen({super.key});

  @override
  State<SendingPrefsScreen> createState() => _SendingPrefsScreenState();
}

class _SendingPrefsScreenState extends State<SendingPrefsScreen> {
  int _undoSendDelay = 5;
  int _emailsPerPage = 10;
  bool _defaultReply = false;
  final List<int> delays = [5, 10, 30];
  final List<int> pageOptions = [10, 20, 50, 100];
  @override
  void initState() {
    super.initState();
    final String token = BlocProvider.of<AuthCubit>(context).token;

    BlocProvider.of<SendingPrefsCubit>(
      context,
    ).sendingPrefsSettingsGet(token: token);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocConsumer<SendingPrefsCubit, SendingPrefsState>(
      listener: (context, state) {
        if (state is SendingPrefsGetSuccess) {
          setState(() {
            final sendingPrefs = state.sendingPrefs;

            _undoSendDelay = sendingPrefs.undoSendDelay;
            _emailsPerPage = sendingPrefs.emailsPerPage;
            _defaultReply = sendingPrefs.defaultReply;
            log(
              "Sending Preferences fetched successfully: Undo Send Delay: $_undoSendDelay, Emails Per Page: $_emailsPerPage, Default Reply: $_defaultReply",
            );
          });
        }
        if (state is SendingPrefsGetFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMessage, Colors.redAccent),
          );
        }
        if (state is SendingPrefsUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMessage, Colors.green),
          );
        } else if (state is SendingPrefsUpdateFailure) {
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
            title: Text(
              S.of(context).Sending_Preferences,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(height: 20),
              Column(
                children: [
                  /// UNDO SEND DELAY
                  NexusSettingsCard(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.undo_rounded, size: 18),
                                SizedBox(width: 8),
                                Text(
                                  S.of(context).Undo_Send_Delay,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            Text(
                              S.of(context).Set_how_long,
                              style: TextStyle(fontSize: 14, height: 1.4),
                            ),

                            const SizedBox(height: 18),

                            Row(
                              children:
                                  delays.map((delay) {
                                    final isSelected = _undoSendDelay == delay;

                                    return Padding(
                                      padding: const EdgeInsets.only(right: 10),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _undoSendDelay = delay;
                                            final String token =
                                                BlocProvider.of<AuthCubit>(
                                                  context,
                                                ).token;

                                            BlocProvider.of<SendingPrefsCubit>(
                                              context,
                                            ).sendingPrefsUpdate(
                                              token: token,
                                              defaultReply: _defaultReply,
                                              undoSendDelay: _undoSendDelay,
                                              emailsPerPage: _emailsPerPage,
                                            );
                                          });
                                        },
                                        child: AnimatedContainer(
                                          duration: const Duration(
                                            milliseconds: 180,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 18,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                isSelected
                                                    ? MyColors.myBlue
                                                    : colors.backgroundColor,
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                            border: Border.all(
                                              color:
                                                  isSelected
                                                      ? MyColors.myBlue
                                                      : colors.borderColor,
                                            ),
                                          ),
                                          child: Text(
                                            "${delay}s",
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color:
                                                  isSelected
                                                      ? Colors.white
                                                      : colors.titleColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  NexusSettingsCard(
                    children: [
                      NexusSettingsSwitch(
                        icon: Icons.reply_all_rounded,
                        title: S.of(context).Default_Reply_All,
                        subtitle: S.of(context).Automatically_set,
                        value: _defaultReply,
                        onChanged: (value) {
                          setState(() {
                            _defaultReply = value;
                            final String token =
                                BlocProvider.of<AuthCubit>(context).token;

                            BlocProvider.of<SendingPrefsCubit>(
                              context,
                            ).sendingPrefsUpdate(
                              token: token,
                              defaultReply: _defaultReply,
                              undoSendDelay: _undoSendDelay,
                              emailsPerPage: _emailsPerPage,
                            );
                          });
                        },
                      ),
                    ],
                  ),

                  NexusSettingsCard(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.blue.shade50,
                              child: const Icon(
                                Icons.view_list_rounded,
                                color: Colors.blue,
                              ),
                            ),

                            const SizedBox(width: 14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    S.of(context).Emails_Per_Page,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    S.of(context).Limit_the_number,
                                    style: TextStyle(fontSize: 14),
                                  ),
                                ],
                              ),
                            ),

                            /// CUSTOM DROPDOWN
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: colors.backgroundColor,
                                border: Border.all(color: colors.borderColor),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<int>(
                                  value: _emailsPerPage,
                                  icon: const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    size: 18,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  dropdownColor: colors.backgroundColorcard,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: MyColors.myBlue,
                                  ),
                                  items:
                                      pageOptions.map((value) {
                                        return DropdownMenuItem<int>(
                                          value: value,
                                          child: Text(
                                            value.toString(),
                                            style: TextStyle(
                                              color: MyColors.myBlue,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() {
                                        _emailsPerPage = value;
                                        final String token =
                                            BlocProvider.of<AuthCubit>(
                                              context,
                                            ).token;

                                        BlocProvider.of<SendingPrefsCubit>(
                                          context,
                                        ).sendingPrefsUpdate(
                                          token: token,
                                          defaultReply: _defaultReply,
                                          undoSendDelay: _undoSendDelay,
                                          emailsPerPage: _emailsPerPage,
                                        );
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Image.asset(
                'assets/images/sending_prefs_settings.png',
                fit: BoxFit.fitWidth,
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }
}
