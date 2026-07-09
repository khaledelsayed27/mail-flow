import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mail_flow/core/nexus_components/nexus_Section_Title.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings%20_card.dart';
import 'package:mail_flow/core/nexus_components/nexus_settings_switch.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/storage_settings_cubit/storage_settings_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';

class StorageSettingsScreen extends StatefulWidget {
  const StorageSettingsScreen({super.key});

  @override
  State<StorageSettingsScreen> createState() => _StorageSettingsScreenState();
}

class _StorageSettingsScreenState extends State<StorageSettingsScreen> {
  bool _autoDeleteTrash = false;
  @override
  void initState() {
    super.initState();
    final String token = BlocProvider.of<AuthCubit>(context).token;

    BlocProvider.of<StorageSettingsCubit>(
      context,
    ).storageSettingsGet(token: token);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocConsumer<StorageSettingsCubit, StorageSettingsState>(
      listener: (context, state) {
        if (state is StorageSettingsGetSuccess) {
          setState(() {
            final storageSettings = state.storageSettings;

            _autoDeleteTrash = storageSettings.autoEmptyTrash;
          });
        }
        if (state is StorageSettingsGetFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.errorMessage, Colors.redAccent),
          );
        }
        if (state is StorageSettingsUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            MyStrings().buildSnackBar(state.successmessage, Colors.green),
          );
        } else if (state is StorageSettingsUpdateFailure) {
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
              S.of(context).Storage_Settings,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(height: 20),
              NexusSectionTitle(text: S.of(context).Storage),
              NexusSettingsCard(
                children: [
                  NexusSettingsSwitch(
                    icon: Icons.delete_outline,
                    title: S.of(context).Auto_Empty_Trash,
                    subtitle: S.of(context).Messages_that_have,
                    value: _autoDeleteTrash,
                    onChanged: (val) {
                      setState(() {
                        _autoDeleteTrash = val;
                        final String token =
                            BlocProvider.of<AuthCubit>(context).token;

                        BlocProvider.of<StorageSettingsCubit>(
                          context,
                        ).storageSettingsUpdate(
                          token: token,
                          autoDeleteTrash: _autoDeleteTrash,
                        );
                        // BlocProvider.of<NotificationSettingsCubit>(
                        //   context,
                        // ).notificationSettingsGet(token: token);
                      });
                    },
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
