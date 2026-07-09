import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/nexus_components/nexus_Section_Title.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings%20_card.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings_switch.dart';
import 'package:mail_flow/core/nexus_components/nexus_time_picker.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/notification_settings/notification_settings_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool pushNotifications = false;
  bool emailAlerts = false;
  bool alertSounds = false;
  bool newEmail = false;
  bool mentions = false;
  bool scheduledMail = false;
  bool spamDetection = false;
  bool enableQuietHours = false;
  TimeOfDay? fromTime = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay? toTime = const TimeOfDay(hour: 8, minute: 0);

  @override
  void initState() {
    super.initState();
    final String token = BlocProvider.of<AuthCubit>(context).token;
    BlocProvider.of<NotificationSettingsCubit>(
      context,
    ).notificationSettingsGet(token: token);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocConsumer<NotificationSettingsCubit, NotificationSettingsState>(
      listener: (context, state) {
        if (state is NotificationSettingsSuccess) {
          setState(() {
            final settings = state.settings;

            pushNotifications = settings.push;
            emailAlerts = settings.email;
            alertSounds = settings.sound;
            newEmail = settings.newemail;
            mentions = settings.mentions;
            scheduledMail = settings.scheduledEmailSent;
            spamDetection = settings.spamDetected;
            enableQuietHours = settings.enabledQuietHours;
            fromTime = TimeOfDay(
              hour: int.parse(settings.fromTime.split(':')[0]),
              minute: int.parse(settings.fromTime.split(':')[1]),
            );
            toTime = TimeOfDay(
              hour: int.parse(settings.toTime.split(':')[0]),
              minute: int.parse(settings.toTime.split(':')[1]),
            );
          });
        }
        if (state is NotificationSettingsFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar('error happened', Colors.redAccent),
          );
        }
        if (state is NotificationChannelUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.message, Colors.green),
          );
        } else if (state is NotificationChannelUpdateFailure) {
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
              S.of(context).Notifications,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Image.asset(
                'assets/images/notification_banner.png',
                fit: BoxFit.fitWidth,
              ),
              const SizedBox(height: 20),
              NexusSectionTitle(text: S.of(context).DELIVERY_CHANNELS),
              NexusSettingsCard(
                children: [
                  NexusSettingsSwitch(
                    icon: Icons.notifications_none,
                    title: S.of(context).Push_Notifications,
                    subtitle: S.of(context).Mobile_and_Desktop_alerts,
                    value: pushNotifications,
                    onChanged: (val) {
                      setState(() {
                        pushNotifications = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<NotificationSettingsCubit>(
                          context,
                        ).notificationChannelsUpdate(
                          token: token,
                          pushNotifications: pushNotifications,
                          emailAlerts: emailAlerts,
                          alertSounds: alertSounds,
                        );
                        // BlocProvider.of<NotificationSettingsCubit>(
                        //   context,
                        // ).notificationSettingsGet(token: token);
                      });
                    },
                  ),

                  const SizedBox(height: 20),
                  NexusSettingsSwitch(
                    icon: Icons.email_outlined,
                    title: S.of(context).Email_Summaries,
                    subtitle: S.of(context).Daily_digest_of_important_items,
                    value: emailAlerts,
                    onChanged: (val) {
                      setState(() {
                        emailAlerts = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<NotificationSettingsCubit>(
                          context,
                        ).notificationChannelsUpdate(
                          token: token,
                          pushNotifications: pushNotifications,
                          emailAlerts: emailAlerts,
                          alertSounds: alertSounds,
                        );
                      });
                    },
                  ),

                  const SizedBox(height: 20),
                  NexusSettingsSwitch(
                    icon: Icons.volume_up_outlined,
                    title: S.of(context).Alert_Sounds,
                    subtitle: S.of(context).Audible_chime_for_alerts,
                    value: alertSounds,
                    onChanged: (val) {
                      setState(() {
                        alertSounds = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<NotificationSettingsCubit>(
                          context,
                        ).notificationChannelsUpdate(
                          token: token,
                          pushNotifications: pushNotifications,
                          emailAlerts: emailAlerts,
                          alertSounds: alertSounds,
                        );
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),
              NexusSectionTitle(text: S.of(context).ALERT_EVENTS),
              const SizedBox(height: 20),
              NexusSettingsCard(
                children: [
                  NexusSettingsSwitch(
                    image: Image.asset('assets/images/new_email.png'),
                    title: "New Email",
                    value: newEmail,
                    onChanged: (val) {
                      setState(() {
                        newEmail = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<NotificationSettingsCubit>(
                          context,
                        ).notificationEventsUpdate(
                          token: token,
                          newEmail: newEmail,
                          mentions: mentions,
                          scheduledEmailSent: scheduledMail,
                          spamDetected: spamDetection,
                        );
                      });
                    },
                  ),

                  const SizedBox(height: 20),
                  NexusSettingsSwitch(
                    image: Image.asset('assets/images/settings_mentions.png'),
                    title: S.of(context).Mentions,
                    value: mentions,
                    onChanged: (val) {
                      setState(() {
                        mentions = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<NotificationSettingsCubit>(
                          context,
                        ).notificationEventsUpdate(
                          token: token,
                          newEmail: newEmail,
                          mentions: mentions,
                          scheduledEmailSent: scheduledMail,
                          spamDetected: spamDetection,
                        );
                      });
                    },
                  ),

                  const SizedBox(height: 20),
                  NexusSettingsSwitch(
                    image: Image.asset('assets/images/settings_scheduled.png'),
                    title: S.of(context).Scheduled_Mail,
                    value: scheduledMail,
                    onChanged: (val) {
                      setState(() {
                        scheduledMail = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<NotificationSettingsCubit>(
                          context,
                        ).notificationEventsUpdate(
                          token: token,
                          newEmail: newEmail,
                          mentions: mentions,
                          scheduledEmailSent: scheduledMail,
                          spamDetected: spamDetection,
                        );
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  NexusSettingsSwitch(
                    image: Image.asset('assets/images/settings_spam.png'),
                    title: S.of(context).Spam_Detection,
                    value: spamDetection,
                    onChanged: (val) {
                      setState(() {
                        spamDetection = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<NotificationSettingsCubit>(
                          context,
                        ).notificationEventsUpdate(
                          token: token,
                          newEmail: newEmail,
                          mentions: mentions,
                          scheduledEmailSent: scheduledMail,
                          spamDetected: spamDetection,
                        );
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              NexusSectionTitle(text: S.of(context).QUIET_HOURS),
              const SizedBox(height: 20),
              NexusSettingsCard(
                children: [
                  NexusSettingsSwitch(
                    image: Image.asset('assets/images/settings_quit_hours.png'),
                    title: S.of(context).Enable_Quiet_Hours,
                    subtitle:
                        S.of(context).Mute_all_notifications_during_this_window,
                    value: enableQuietHours,
                    onChanged: (val) {
                      setState(() {
                        enableQuietHours = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<NotificationSettingsCubit>(
                          context,
                        ).notificationQuietHoursUpdate(
                          token: token,
                          enabled: enableQuietHours,
                          from: formatTime(fromTime!),
                          to: formatTime(toTime!),
                        );
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _TimeSection(
                          title: S.of(context).From,
                          child: NexusTimePicker(
                            enabled: enableQuietHours,
                            selectedTime: fromTime,
                            emptysuffix: true,

                            onTimeChanged: (time) {
                              setState(() {
                                fromTime = time;
                                final String token =
                                    BlocProvider.of<AuthCubit>(context).token;

                                BlocProvider.of<NotificationSettingsCubit>(
                                  context,
                                ).notificationQuietHoursUpdate(
                                  token: token,
                                  enabled: enableQuietHours,
                                  from: formatTime(fromTime!),
                                  to: formatTime(toTime!),
                                );
                              });
                            },
                          ),
                        ),
                      ),

                      const SizedBox(width: 18),

                      Expanded(
                        child: _TimeSection(
                          title: S.of(context).To,
                          child: NexusTimePicker(
                            enabled: enableQuietHours,
                            selectedTime: toTime,
                            emptysuffix: true,
                            onTimeChanged: (time) {
                              setState(() {
                                toTime = time;
                                final String token =
                                    BlocProvider.of<AuthCubit>(context).token;

                                BlocProvider.of<NotificationSettingsCubit>(
                                  context,
                                ).notificationQuietHoursUpdate(
                                  token: token,
                                  enabled: enableQuietHours,
                                  from: formatTime(fromTime!),
                                  to: formatTime(toTime!),
                                );
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  String formatTime(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }
}

class _TimeSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _TimeSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF9A9A9A),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
