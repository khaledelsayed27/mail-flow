import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings%20_card.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings_tile.dart';
import 'package:mail_flow/core/provider/local_lang.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/provider/theme/theme_provider.dart';
import 'package:mail_flow/core/routes.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/appearance_settings_cubit/appearance_settings_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isDarkMood = false;
  String _language = 'en';
  String _name = '';
  String _email = '';
  String _provider = '';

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
                        log('Selected language: ${locale.languageCode}');
                        setState(() {
                          _language = locale.languageCode;
                        });
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<AppearanceSettingsCubit>(
                          context,
                        ).appearanceSettingsUpdate(
                          token: token,
                          darkMode: _isDarkMood,
                          language: _language,
                        );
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
  void initState() {
    super.initState();
    final String token = BlocProvider.of<AuthCubit>(context).token;

    BlocProvider.of<AppearanceSettingsCubit>(
      context,
    ).appearanceSettingsGet(token: token);

    BlocProvider.of<AuthCubit>(context).userInfoSettingsGet(token: token);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    // final isDarkMode = context.watch<ThemeProvider>().isDarkMode;

    return BlocConsumer<AppearanceSettingsCubit, AppearanceSettingsState>(
      listener: (context, state) {
        if (state is AppearanceSettingsGetSuccess) {
          setState(() {
            final appearanceSettings = state.appearanceSettings;

            _isDarkMood = appearanceSettings.darkMode;
            _language = appearanceSettings.language;
          });
        }
        if (state is AppearanceSettingsGetFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMessage, Colors.redAccent),
          );
        }
        if (state is AppearanceSettingsUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successMessage, Colors.green),
          );
        } else if (state is AppearanceSettingsUpdateFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMessage, Colors.redAccent),
          );
        }
      },
      builder: (context, state) {
        return BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthLogInSuccess) {
              Navigator.pushReplacementNamed(context, authScreenRoute);
            } else if (state is AuthLogInFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                MyStrings().buildSnackBar(
                  state.errorMesssage,
                  Colors.redAccent,
                ),
              );
            }
            if (state is AuthUserInfoSuccess) {
              _name = state.userinfo.name;
              _email = state.userinfo.email;
              _provider = state.userinfo.provider;
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: colors.backgroundColor,
              appBar: AppBar(
                backgroundColor: colors.backgroundColor,
                toolbarHeight: 72,
                actions: [
                  SizedBox(width: 5),
                  Container(
                    width: 40,
                    height: 40,
                    margin: const EdgeInsets.only(right: 18),
                    decoration: BoxDecoration(
                      color: colors.cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colors.borderColor),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.settings_outlined,
                        color: MyColors.myBlue,
                      ),
                      color: const Color(0xFF8D97A8),
                      onPressed: () {
                        Navigator.pushNamed(context, settingsScreenRoute);
                      },
                    ),
                  ),
                  SizedBox(width: 5),
                ],
                elevation: 0,
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    children: [
                      const SizedBox(height: 6),
                      Image.asset('assets/images/profile_image.png'),
                      // const SizedBox(height: 5),
                      Text(
                        _name,
                        style: TextStyle(
                          color: colors.titleColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _email,
                        style: TextStyle(
                          color: colors.subtitleColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: MyColors.myLightBlue,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          _provider,
                          style: TextStyle(
                            color: MyColors.myBlue,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      _sectionTitle('ACCOUNT', colors.sectionTextColor),
                      NexusSettingsCard(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                personalInformationScreenRoute,
                              );
                            },
                            child: NexusSettingsTile(
                              icon: Icons.person_outline_rounded,
                              title: S.of(context).Personal_Information,
                              trailing: const Icon(Icons.chevron_right),
                            ),
                          ),
                          // NexusSettingsTile(
                          //   icon: Icons.shield_outlined,
                          //   title: S.of(context).Password_Security,
                          //   trailing: const Icon(Icons.chevron_right),
                          // ),
                          // NexusSettingsTile(
                          //   icon: Icons.credit_card_outlined,
                          //   title: S.of(context).Subscription_Management,
                          //   trailing: const Icon(Icons.chevron_right),
                          //   showDivider: false,
                          // ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      _sectionTitle('PREFERENCES', colors.sectionTextColor),
                      NexusSettingsCard(
                        children: [
                          InkWell(
                            onTap: () {
                              _showLanguageDialog(context);
                            },
                            child: NexusSettingsTile(
                              icon: Icons.language,
                              title: S.of(context).Language,

                              trailing: const Icon(Icons.chevron_right),
                            ),
                          ),
                          NexusSettingsTile(
                            icon: Icons.nightlight_round,
                            title: S.of(context).Dark_Mode,

                            trailing: Switch(
                              value: _isDarkMood,
                              onChanged: (value) {
                                _isDarkMood = value;
                                context.read<ThemeProvider>().setThemeMode(
                                  _isDarkMood,
                                );
                                final String token =
                                    BlocProvider.of<AuthCubit>(context).token;

                                BlocProvider.of<AppearanceSettingsCubit>(
                                  context,
                                ).appearanceSettingsUpdate(
                                  token: token,
                                  darkMode: _isDarkMood,
                                  language: _language,
                                );
                              },
                              activeColor: Colors.white,
                              activeTrackColor: MyColors.myBlue,
                              inactiveThumbColor: Colors.white,
                              inactiveTrackColor: const Color(0xFFDDE3EC),
                              trackOutlineColor: WidgetStateProperty.all(
                                Colors.transparent,
                              ),
                            ),
                            showDivider: false,
                          ),
                        ],
                      ),
                      // const SizedBox(height: 18),
                      // _sectionTitle('SUPPORT', colors.sectionTextColor),
                      // NexusSettingsCard(
                      //   children: [
                      //     NexusSettingsTile(
                      //       icon: Icons.help_outline_rounded,
                      //       title: S.of(context).Help_Center,
                      //       trailing: const Icon(Icons.chevron_right),
                      //     ),
                      //     NexusSettingsTile(
                      //       icon: Icons.description_outlined,
                      //       title: S.of(context).Privacy_Terms,
                      //       trailing: const Icon(Icons.chevron_right),
                      //       showDivider: false,
                      //     ),
                      //   ],
                      // ),
                      const SizedBox(height: 30),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF1F1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFFFD9D9)),
                        ),
                        child: TextButton.icon(
                          onPressed: () {
                            final String token =
                                BlocProvider.of<AuthCubit>(context).token;

                            BlocProvider.of<AuthCubit>(
                              context,
                            ).authLogOut(token: token);
                          },
                          icon: const Icon(
                            Icons.logout_rounded,
                            color: MyColors.myRed,
                          ),
                          label: Text(
                            S.of(context).Logout,
                            style: TextStyle(
                              color: MyColors.myRed,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _sectionTitle(String title, Color sectionTextColor) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 2, bottom: 10),
        child: Text(
          title,
          style: TextStyle(
            color: sectionTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }
}
