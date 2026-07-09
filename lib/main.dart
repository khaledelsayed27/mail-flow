import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:mail_flow/core/app_router.dart';
import 'package:mail_flow/core/provider/local_lang.dart';
import 'package:mail_flow/core/provider/theme/theme_provider.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/auth/auth_cubit.dart';
import 'package:mail_flow/features/home/presentation/viewModel/Email/email_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/appearance_settings_cubit/appearance_settings_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/notification_settings/notification_settings_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/profile_settings_cubit/profile_settings_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/reading_prefs_cubit/reading_prefs_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/sending_prefs_cubit/sending_prefs_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/signure_settings_cubit/signure_settings_cubit.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/cubit/storage_settings_cubit/storage_settings_cubit.dart';
import 'package:mail_flow/generated/l10n.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => EmailCubit()),
        BlocProvider(create: (context) => NotificationSettingsCubit()),
        BlocProvider(create: (context) => StorageSettingsCubit()),
        BlocProvider(create: (context) => ReadingPrefsCubit()),
        BlocProvider(create: (context) => ProfileSettingsCubit()),
        BlocProvider(create: (context) => SendingPrefsCubit()),
        BlocProvider(create: (context) => AppearanceSettingsCubit()),
        BlocProvider(create: (context) => SignureSettingsCubit()),
      ],
      child: MailFlow(appRouter: AppRouter()),
    ),
  );
}

class MailFlow extends StatelessWidget {
  final AppRouter appRouter;

  const MailFlow({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      // locale: const Locale('ar'),
      locale: localeProvider.locale,
      themeMode: themeProvider.themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
      ),
      darkTheme: ThemeData(brightness: Brightness.dark),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        FlutterQuillLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      title: 'MailFlow App',
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
