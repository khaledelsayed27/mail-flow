import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings%20_card.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings_switch.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/reading_prefs_cubit/reading_prefs_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';

class ReadingSettingsScreen extends StatefulWidget {
  const ReadingSettingsScreen({super.key});

  @override
  State<ReadingSettingsScreen> createState() => _ReadingSettingsScreenState();
}

class _ReadingSettingsScreenState extends State<ReadingSettingsScreen> {
  bool _autoMark = false;
  bool _showSnippets = false;
  bool _readReceipts = false;
  @override
  void initState() {
    super.initState();
    final String token = BlocProvider.of<AuthCubit>(context).token;

    BlocProvider.of<ReadingPrefsCubit>(
      context,
    ).readingPrefsSettingsGet(token: token);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocConsumer<ReadingPrefsCubit, ReadingPrefsState>(
      listener: (context, state) {
        if (state is ReadingPrefsGetSuccess) {
          setState(() {
            final readingPrefs = state.readingPrefs;

            _autoMark = readingPrefs.autoMark;
            _showSnippets = readingPrefs.showSnippets;
            _readReceipts = readingPrefs.readReceipts;
          });
        }
        if (state is ReadingPrefsGetFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMessage, Colors.redAccent),
          );
        }
        if (state is ReadingPrefsUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMessage, Colors.green),
          );
        } else if (state is ReadingPrefsUpdateFailure) {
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
              S.of(context).Reading_Preferences,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36),
                child: Text(
                  S.of(context).Customize_how_you,
                  style: TextStyle(color: colors.titleColor, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 32),
              NexusSettingsCard(
                children: [
                  NexusSettingsSwitch(
                    title: S.of(context).Auto_Mark_as_Read,
                    subtitle: S.of(context).Automatically_mark_emails,
                    value: _autoMark,
                    onChanged: (val) {
                      setState(() {
                        _autoMark = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<ReadingPrefsCubit>(
                          context,
                        ).readingPrefsUpdate(
                          token: token,
                          autoMark: _autoMark,
                          showSnippets: _showSnippets,
                          readReceipts: _readReceipts,
                        );
                      });
                    },
                  ),
                  SizedBox(height: 20),
                  NexusSettingsSwitch(
                    title: S.of(context).Show_Email_Preview_Snippets,
                    subtitle: S.of(context).Display_the_first,
                    value: _showSnippets,
                    onChanged: (val) {
                      setState(() {
                        _showSnippets = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<ReadingPrefsCubit>(
                          context,
                        ).readingPrefsUpdate(
                          token: token,
                          autoMark: _autoMark,
                          showSnippets: _showSnippets,
                          readReceipts: _readReceipts,
                        );
                      });
                    },
                  ),
                  SizedBox(height: 20),
                  NexusSettingsSwitch(
                    title: S.of(context).Read_Receipts,
                    subtitle: S.of(context).Notify_senders_when,
                    value: _readReceipts,
                    onChanged: (val) {
                      setState(() {
                        _readReceipts = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<ReadingPrefsCubit>(
                          context,
                        ).readingPrefsUpdate(
                          token: token,
                          autoMark: _autoMark,
                          showSnippets: _showSnippets,
                          readReceipts: _readReceipts,
                        );
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),
              Image.asset(
                'assets/images/reading_settings_focus.png',
                fit: BoxFit.fitWidth,
              ),
              SizedBox(height: 20),
              Image.asset(
                'assets/images/reading_Settings_sync.png',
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
