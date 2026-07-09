// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Email`
  String get Email {
    return Intl.message('Email', name: 'Email', desc: '', args: []);
  }

  /// `Email Address`
  String get Email_Address {
    return Intl.message(
      'Email Address',
      name: 'Email_Address',
      desc: '',
      args: [],
    );
  }

  /// `Enter Your Email`
  String get Enter_Your_Email {
    return Intl.message(
      'Enter Your Email',
      name: 'Enter_Your_Email',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter Email Address`
  String get Please_Enter_Email_Address {
    return Intl.message(
      'Please Enter Email Address',
      name: 'Please_Enter_Email_Address',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Email Address`
  String get Invalid_Email_Address {
    return Intl.message(
      'Invalid Email Address',
      name: 'Invalid_Email_Address',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get Send {
    return Intl.message('Send', name: 'Send', desc: '', args: []);
  }

  /// `Log in to MailFlow`
  String get Log_in_to_MailFlow {
    return Intl.message(
      'Log in to MailFlow',
      name: 'Log_in_to_MailFlow',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back`
  String get Welcome_Back {
    return Intl.message(
      'Welcome Back',
      name: 'Welcome_Back',
      desc: '',
      args: [],
    );
  }

  /// `Enter your credentials to access your account`
  String get Enter_your_credentials_to_access_your_account {
    return Intl.message(
      'Enter your credentials to access your account',
      name: 'Enter_your_credentials_to_access_your_account',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get Password {
    return Intl.message('Password', name: 'Password', desc: '', args: []);
  }

  /// `Please Enter Password`
  String get Please_Enter_Password {
    return Intl.message(
      'Please Enter Password',
      name: 'Please_Enter_Password',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get Remember_me {
    return Intl.message('Remember Me', name: 'Remember_me', desc: '', args: []);
  }

  /// `Forgot Password?`
  String get Forgot_Password {
    return Intl.message(
      'Forgot Password?',
      name: 'Forgot_Password',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get Sign_in {
    return Intl.message('Sign In', name: 'Sign_in', desc: '', args: []);
  }

  /// `Dont have an account yet?`
  String get Dont_have_an_account_yet {
    return Intl.message(
      'Dont have an account yet?',
      name: 'Dont_have_an_account_yet',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get Sign_up {
    return Intl.message('Sign Up', name: 'Sign_up', desc: '', args: []);
  }

  /// `Create your account`
  String get Create_your_account {
    return Intl.message(
      'Create your account',
      name: 'Create_your_account',
      desc: '',
      args: [],
    );
  }

  /// `Join MailFlow to streamline your communtication.`
  String get Join_MailFlow_to_streamline_your_communtication {
    return Intl.message(
      'Join MailFlow to streamline your communtication.',
      name: 'Join_MailFlow_to_streamline_your_communtication',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get Full_Name {
    return Intl.message('Full Name', name: 'Full_Name', desc: '', args: []);
  }

  /// `Please Enter Your Full Name`
  String get Please_Enter_Your_Full_Name {
    return Intl.message(
      'Please Enter Your Full Name',
      name: 'Please_Enter_Your_Full_Name',
      desc: '',
      args: [],
    );
  }

  /// `I agree with`
  String get I_agree_with {
    return Intl.message(
      'I agree with',
      name: 'I_agree_with',
      desc: '',
      args: [],
    );
  }

  /// `Terms`
  String get Terms {
    return Intl.message('Terms', name: 'Terms', desc: '', args: []);
  }

  /// `and`
  String get and {
    return Intl.message('and', name: 'and', desc: '', args: []);
  }

  /// `Privacy policy`
  String get Privacy_policy {
    return Intl.message(
      'Privacy policy',
      name: 'Privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get Create_Account {
    return Intl.message(
      'Create Account',
      name: 'Create_Account',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get Already_have_an_account {
    return Intl.message(
      'Already have an account?',
      name: 'Already_have_an_account',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get Confirm_Password {
    return Intl.message(
      'Confirm Password',
      name: 'Confirm_Password',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get Please_confirm_your_Password {
    return Intl.message(
      'Please confirm your password',
      name: 'Please_confirm_your_Password',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwords_do_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'passwords_do_not_match',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get Continue_with_Google {
    return Intl.message(
      'Continue with Google',
      name: 'Continue_with_Google',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Microsoft`
  String get Continue_with_Microsoft {
    return Intl.message(
      'Continue with Microsoft',
      name: 'Continue_with_Microsoft',
      desc: '',
      args: [],
    );
  }

  /// `Create`
  String get Create {
    return Intl.message('Create', name: 'Create', desc: '', args: []);
  }

  /// `Personal Information`
  String get Personal_Information {
    return Intl.message(
      'Personal Information',
      name: 'Personal_Information',
      desc: '',
      args: [],
    );
  }

  /// `Password & Security`
  String get Password_Security {
    return Intl.message(
      'Password & Security',
      name: 'Password_Security',
      desc: '',
      args: [],
    );
  }

  /// `Subscription Management`
  String get Subscription_Management {
    return Intl.message(
      'Subscription Management',
      name: 'Subscription_Management',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get Notifications {
    return Intl.message(
      'Notifications',
      name: 'Notifications',
      desc: '',
      args: [],
    );
  }

  /// `Help Center`
  String get Help_Center {
    return Intl.message('Help Center', name: 'Help_Center', desc: '', args: []);
  }

  /// `Privacy & Terms`
  String get Privacy_Terms {
    return Intl.message(
      'Privacy & Terms',
      name: 'Privacy_Terms',
      desc: '',
      args: [],
    );
  }

  /// `LogOut`
  String get Logout {
    return Intl.message('LogOut', name: 'Logout', desc: '', args: []);
  }

  /// `Save Draft`
  String get Save_Draft {
    return Intl.message('Save Draft', name: 'Save_Draft', desc: '', args: []);
  }

  /// `Schedule Send`
  String get Schedule_Send {
    return Intl.message(
      'Schedule Send',
      name: 'Schedule_Send',
      desc: '',
      args: [],
    );
  }

  /// `Discard`
  String get Discard {
    return Intl.message('Discard', name: 'Discard', desc: '', args: []);
  }

  /// `Please Enter Subject Title`
  String get Please_Enter_Subject_Title {
    return Intl.message(
      'Please Enter Subject Title',
      name: 'Please_Enter_Subject_Title',
      desc: '',
      args: [],
    );
  }

  /// `Enter Subject Title`
  String get Enter_Subject_Title {
    return Intl.message(
      'Enter Subject Title',
      name: 'Enter_Subject_Title',
      desc: '',
      args: [],
    );
  }

  /// `Add secondary recipients`
  String get Add_secondary_recipients {
    return Intl.message(
      'Add secondary recipients',
      name: 'Add_secondary_recipients',
      desc: '',
      args: [],
    );
  }

  /// `Write your message...`
  String get Write_your_message {
    return Intl.message(
      'Write your message...',
      name: 'Write_your_message',
      desc: '',
      args: [],
    );
  }

  /// `Mail`
  String get Mail {
    return Intl.message('Mail', name: 'Mail', desc: '', args: []);
  }

  /// `Inbox`
  String get Inbox {
    return Intl.message('Inbox', name: 'Inbox', desc: '', args: []);
  }

  /// `Starred`
  String get Starred {
    return Intl.message('Starred', name: 'Starred', desc: '', args: []);
  }

  /// `Sent`
  String get Sent {
    return Intl.message('Sent', name: 'Sent', desc: '', args: []);
  }

  /// `Snoozed`
  String get Snoozed {
    return Intl.message('Snoozed', name: 'Snoozed', desc: '', args: []);
  }

  /// `Draft`
  String get Draft {
    return Intl.message('Draft', name: 'Draft', desc: '', args: []);
  }

  /// `More`
  String get More {
    return Intl.message('More', name: 'More', desc: '', args: []);
  }

  /// `Scheduled`
  String get Scheduled {
    return Intl.message('Scheduled', name: 'Scheduled', desc: '', args: []);
  }

  /// `Spam`
  String get Spam {
    return Intl.message('Spam', name: 'Spam', desc: '', args: []);
  }

  /// `Bin`
  String get Bin {
    return Intl.message('Bin', name: 'Bin', desc: '', args: []);
  }

  /// `Search ...`
  String get Search {
    return Intl.message('Search ...', name: 'Search', desc: '', args: []);
  }

  /// `Language`
  String get Language {
    return Intl.message('Language', name: 'Language', desc: '', args: []);
  }

  /// `Dark Mode`
  String get Dark_Mode {
    return Intl.message('Dark Mode', name: 'Dark_Mode', desc: '', args: []);
  }

  /// `Account Settings`
  String get Account_Settings {
    return Intl.message(
      'Account Settings',
      name: 'Account_Settings',
      desc: '',
      args: [],
    );
  }

  /// `MAil Settings`
  String get MAil_Settings {
    return Intl.message(
      'MAil Settings',
      name: 'MAil_Settings',
      desc: '',
      args: [],
    );
  }

  /// `Storage Settings`
  String get Storage_Settings {
    return Intl.message(
      'Storage Settings',
      name: 'Storage_Settings',
      desc: '',
      args: [],
    );
  }

  /// `Sending Preferences`
  String get Sending_Preferences {
    return Intl.message(
      'Sending Preferences',
      name: 'Sending_Preferences',
      desc: '',
      args: [],
    );
  }

  /// `Reading Preferences`
  String get Reading_Preferences {
    return Intl.message(
      'Reading Preferences',
      name: 'Reading_Preferences',
      desc: '',
      args: [],
    );
  }

  /// `Email Signature`
  String get Email_Signature {
    return Intl.message(
      'Email Signature',
      name: 'Email_Signature',
      desc: '',
      args: [],
    );
  }

  /// `Push Notifications`
  String get Push_Notifications {
    return Intl.message(
      'Push Notifications',
      name: 'Push_Notifications',
      desc: '',
      args: [],
    );
  }

  /// `Mobile and Desktop alerts`
  String get Mobile_and_Desktop_alerts {
    return Intl.message(
      'Mobile and Desktop alerts',
      name: 'Mobile_and_Desktop_alerts',
      desc: '',
      args: [],
    );
  }

  /// `Email Summaries`
  String get Email_Summaries {
    return Intl.message(
      'Email Summaries',
      name: 'Email_Summaries',
      desc: '',
      args: [],
    );
  }

  /// `Daily digest of important items`
  String get Daily_digest_of_important_items {
    return Intl.message(
      'Daily digest of important items',
      name: 'Daily_digest_of_important_items',
      desc: '',
      args: [],
    );
  }

  /// `Alert Sounds`
  String get Alert_Sounds {
    return Intl.message(
      'Alert Sounds',
      name: 'Alert_Sounds',
      desc: '',
      args: [],
    );
  }

  /// `Audible chime for alerts`
  String get Audible_chime_for_alerts {
    return Intl.message(
      'Audible chime for alerts',
      name: 'Audible_chime_for_alerts',
      desc: '',
      args: [],
    );
  }

  /// `ALERT EVENTS`
  String get ALERT_EVENTS {
    return Intl.message(
      'ALERT EVENTS',
      name: 'ALERT_EVENTS',
      desc: '',
      args: [],
    );
  }

  /// `DELIVERY CHANNELS`
  String get DELIVERY_CHANNELS {
    return Intl.message(
      'DELIVERY CHANNELS',
      name: 'DELIVERY_CHANNELS',
      desc: '',
      args: [],
    );
  }

  /// `Mentions`
  String get Mentions {
    return Intl.message('Mentions', name: 'Mentions', desc: '', args: []);
  }

  /// `Scheduled Mail`
  String get Scheduled_Mail {
    return Intl.message(
      'Scheduled Mail',
      name: 'Scheduled_Mail',
      desc: '',
      args: [],
    );
  }

  /// `Spam Detection`
  String get Spam_Detection {
    return Intl.message(
      'Spam Detection',
      name: 'Spam_Detection',
      desc: '',
      args: [],
    );
  }

  /// `QUIET HOURS`
  String get QUIET_HOURS {
    return Intl.message('QUIET HOURS', name: 'QUIET_HOURS', desc: '', args: []);
  }

  /// `Enable Quiet Hours`
  String get Enable_Quiet_Hours {
    return Intl.message(
      'Enable Quiet Hours',
      name: 'Enable_Quiet_Hours',
      desc: '',
      args: [],
    );
  }

  /// `Mute all notifications during this window`
  String get Mute_all_notifications_during_this_window {
    return Intl.message(
      'Mute all notifications during this window',
      name: 'Mute_all_notifications_during_this_window',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get From {
    return Intl.message('From', name: 'From', desc: '', args: []);
  }

  /// `To`
  String get To {
    return Intl.message('To', name: 'To', desc: '', args: []);
  }

  /// `Storage`
  String get Storage {
    return Intl.message('Storage', name: 'Storage', desc: '', args: []);
  }

  /// `Auto Empty Trash`
  String get Auto_Empty_Trash {
    return Intl.message(
      'Auto Empty Trash',
      name: 'Auto_Empty_Trash',
      desc: '',
      args: [],
    );
  }

  /// `Messages that have been in the Trash for more than 30 days will be automatically deleted.`
  String get Messages_that_have {
    return Intl.message(
      'Messages that have been in the Trash for more than 30 days will be automatically deleted.',
      name: 'Messages_that_have',
      desc: '',
      args: [],
    );
  }

  /// `Undo Send Delay`
  String get Undo_Send_Delay {
    return Intl.message(
      'Undo Send Delay',
      name: 'Undo_Send_Delay',
      desc: '',
      args: [],
    );
  }

  /// `Set how long you have to cancel an email after hitting send.`
  String get Set_how_long {
    return Intl.message(
      'Set how long you have to cancel an email after hitting send.',
      name: 'Set_how_long',
      desc: '',
      args: [],
    );
  }

  /// `Default Reply All`
  String get Default_Reply_All {
    return Intl.message(
      'Default Reply All',
      name: 'Default_Reply_All',
      desc: '',
      args: [],
    );
  }

  /// `Automatically set 'Reply All' as the primary action for group emails.`
  String get Automatically_set {
    return Intl.message(
      'Automatically set \'Reply All\' as the primary action for group emails.',
      name: 'Automatically_set',
      desc: '',
      args: [],
    );
  }

  /// `Emails Per Page`
  String get Emails_Per_Page {
    return Intl.message(
      'Emails Per Page',
      name: 'Emails_Per_Page',
      desc: '',
      args: [],
    );
  }

  /// `Limit the number of threads visible in your inbox.`
  String get Limit_the_number {
    return Intl.message(
      'Limit the number of threads visible in your inbox.',
      name: 'Limit_the_number',
      desc: '',
      args: [],
    );
  }

  /// `Customize how you interact with your messages for maximum productivity.`
  String get Customize_how_you {
    return Intl.message(
      'Customize how you interact with your messages for maximum productivity.',
      name: 'Customize_how_you',
      desc: '',
      args: [],
    );
  }

  /// `Auto Mark as Read`
  String get Auto_Mark_as_Read {
    return Intl.message(
      'Auto Mark as Read',
      name: 'Auto_Mark_as_Read',
      desc: '',
      args: [],
    );
  }

  /// `Automatically mark emails as read after opening them for more than 2 seconds.`
  String get Automatically_mark_emails {
    return Intl.message(
      'Automatically mark emails as read after opening them for more than 2 seconds.',
      name: 'Automatically_mark_emails',
      desc: '',
      args: [],
    );
  }

  /// `Show Email Preview Snippets`
  String get Show_Email_Preview_Snippets {
    return Intl.message(
      'Show Email Preview Snippets',
      name: 'Show_Email_Preview_Snippets',
      desc: '',
      args: [],
    );
  }

  /// `Display the first few lines of a message in your inbox list for quick scanning.`
  String get Display_the_first {
    return Intl.message(
      'Display the first few lines of a message in your inbox list for quick scanning.',
      name: 'Display_the_first',
      desc: '',
      args: [],
    );
  }

  /// `Read Receipts`
  String get Read_Receipts {
    return Intl.message(
      'Read Receipts',
      name: 'Read_Receipts',
      desc: '',
      args: [],
    );
  }

  /// `Notify senders when you've read their messages. Helps in maintaining transparent communication.`
  String get Notify_senders_when {
    return Intl.message(
      'Notify senders when you\'ve read their messages. Helps in maintaining transparent communication.',
      name: 'Notify_senders_when',
      desc: '',
      args: [],
    );
  }

  /// `Signature`
  String get Signature {
    return Intl.message('Signature', name: 'Signature', desc: '', args: []);
  }

  /// `Customize how you appear in every email you send.`
  String get Customize_how_you_appear {
    return Intl.message(
      'Customize how you appear in every email you send.',
      name: 'Customize_how_you_appear',
      desc: '',
      args: [],
    );
  }

  /// `Sent from Nexus Mail`
  String get Sent_from_Nexus_Mail {
    return Intl.message(
      'Sent from Nexus Mail',
      name: 'Sent_from_Nexus_Mail',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
