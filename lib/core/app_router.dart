import 'package:flutter/material.dart';
import 'package:mail_flow/core/routes.dart';
import 'package:mail_flow/features/authh/presentation/pages/Login_Screen.dart';
import 'package:mail_flow/features/authh/presentation/pages/config_Screen.dart';
import 'package:mail_flow/features/authh/presentation/pages/create_Account.dart';
import 'package:mail_flow/features/authh/presentation/pages/forget_pass_Screen.dart';
import 'package:mail_flow/features/home/presentation/pages/home_Screen.dart';
import 'package:mail_flow/features/home/presentation/pages/email_Details_Screen.dart';
import 'package:mail_flow/features/home/presentation/pages/send_Mail_Screen.dart';
import 'package:mail_flow/features/home/presentation/viewModel/mail_Class.dart';
import 'package:mail_flow/features/profile/presentation/pages/settings/email_Signure_Screen.dart';
import 'package:mail_flow/features/profile/presentation/pages/settings/notification_Settings_Screen.dart';
import 'package:mail_flow/features/profile/presentation/pages/profile/personal_info_Screen.dart';
import 'package:mail_flow/features/profile/presentation/pages/profile_Screen.dart';
import 'package:mail_flow/features/profile/presentation/pages/settings/reading_settings_screen.dart';
import 'package:mail_flow/features/profile/presentation/pages/settings/sending_prefs_Screen.dart';
import 'package:mail_flow/features/profile/presentation/pages/settings_Screen.dart';
import 'package:mail_flow/features/profile/presentation/pages/settings/storage_settings_screen.dart';
import 'package:mail_flow/features/splash/presentation/splash_Screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splashScreenRoute:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case authScreenRoute:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case forgetPassScreenRoute:
        return MaterialPageRoute(builder: (_) => ForgetPassScreen());
      case homeScreenRoute:
        return MaterialPageRoute(
          builder: (_) => HomeScreen(selectedFilter: 'inbox'),
        );
      case configScreenRoute:
        return MaterialPageRoute(builder: (_) => ConfigScreen());
      case createaccountScreenRoute:
        return MaterialPageRoute(builder: (_) => CreateAccount());
      case profileScreenRoute:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      case settingsScreenRoute:
        return MaterialPageRoute(builder: (_) => SettingsScreen());
      case notificationSettingsScreenRoute:
        return MaterialPageRoute(builder: (_) => NotificationSettingsScreen());
      case storageSettingsScreenRoute:
        return MaterialPageRoute(builder: (_) => StorageSettingsScreen());
      case readingPreferencesSettingsScreenRoute:
        return MaterialPageRoute(builder: (_) => ReadingSettingsScreen());
      case personalInformationScreenRoute:
        return MaterialPageRoute(builder: (_) => PersonalInfoScreen());
      case sendingPrefsScreenRoute:
        return MaterialPageRoute(builder: (_) => SendingPrefsScreen());
      case emailSingureScreenRoute:
        return MaterialPageRoute(builder: (_) => EmailSignureScreen());
      case emailDetailsScreenRoute:
        return MaterialPageRoute(
          builder:
              (_) => EmailDetailsScreen(
                mailDetails: settings.arguments as EmailModel,
              ),
        );
      case sendMailScreenRoute:
        return MaterialPageRoute(
          builder: (_) => SendMailScreen(singleEmail: null, reply: null),
        );
      default:
        return null;
    }
  }
}
