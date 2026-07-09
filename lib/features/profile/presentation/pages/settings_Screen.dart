import 'package:flutter/material.dart';
import 'package:mail_flow/core/nexus_components/nexus_Section_Title.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings%20_card.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings_tile.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/routes.dart';
import 'package:mail_flow/generated/l10n.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool pushNotifications = false;
  bool emailAlerts = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      backgroundColor: colors.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: colors.backgroundColor,
        foregroundColor: colors.titleColor,
        title: Text(
          S.of(context).Account_Settings,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          NexusSectionTitle(text: S.of(context).MAil_Settings),
          NexusSettingsCard(
            children: [
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, notificationSettingsScreenRoute);
                },
                child: NexusSettingsTile(
                  icon: Icons.notifications_none,
                  title: S.of(context).Notifications,
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, storageSettingsScreenRoute);
                },
                child: NexusSettingsTile(
                  image: Image.asset('assets/images/storage_Settings.png'),
                  title: S.of(context).Storage_Settings,
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, sendingPrefsScreenRoute);
                },
                child: NexusSettingsTile(
                  image: Image.asset('assets/images/sending_preferences.png'),
                  title: S.of(context).Sending_Preferences,
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    readingPreferencesSettingsScreenRoute,
                  );
                },
                child: NexusSettingsTile(
                  image: Image.asset('assets/images/reading_Settings.png'),
                  title: S.of(context).Reading_Preferences,
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, emailSingureScreenRoute);
                },
                child: NexusSettingsTile(
                  image: Image.asset('assets/images/Signature_Settings.png'),
                  title: S.of(context).Email_Signature,
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              // switchTile(
              //   icon: Icons.notifications_none,
              //   title: "Push Notifications",
              //   value: pushNotifications,
              //   onChanged: (val) {
              //     setState(() => pushNotifications = val);
              //   },
              // ),
              // switchTile(
              //   icon: Icons.email_outlined,
              //   title: "Email Alerts",
              //   value: emailAlerts,
              //   onChanged: (val) {
              //     setState(() => emailAlerts = val);
              //   },
              // ),
            ],
          ),
          const SizedBox(height: 20),

          // const SizedBox(height: 20),

          // const NexusSectionTitle(text: "SECURITY"),
          // NexusSettingsCard(
          //   children: [
          //     NexusSettingsTile(
          //       icon: Icons.lock_outline,
          //       title: "Change Password",
          //       trailing: const Icon(Icons.chevron_right),
          //     ),
          //     // NexusSettingsTile(
          //     //   icon: Icons.verified_user_outlined,
          //     //   title: "Two-factor Authentication",
          //     //   subtitle: "Enabled",
          //     //   trailing: const Icon(Icons.chevron_right),
          //     // ),
          //   ],
          // ),
        ],
      ),
    );
  }
}
