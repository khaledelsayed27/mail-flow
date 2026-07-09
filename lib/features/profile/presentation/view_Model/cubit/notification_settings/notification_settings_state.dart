part of 'notification_settings_cubit.dart';

@immutable
sealed class NotificationSettingsState {}

final class NotificationSettingsInitial extends NotificationSettingsState {}

final class NotificationSettingsLoading extends NotificationSettingsState {}

final class NotificationSettingsSuccess extends NotificationSettingsState {
  final NotificationSettingsModel settings;

  NotificationSettingsSuccess({required this.settings});
}

final class NotificationSettingsFailure extends NotificationSettingsState {}

//////////////////////////////////////////
final class NotificationChannelUpdateLoading
    extends NotificationSettingsState {}

final class NotificationChannelUpdateSuccess extends NotificationSettingsState {
  final String message;
  NotificationChannelUpdateSuccess({required this.message});
}

final class NotificationChannelUpdateFailure extends NotificationSettingsState {
  final String errorMessage;
  NotificationChannelUpdateFailure({required this.errorMessage});
}
