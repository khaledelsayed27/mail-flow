part of 'appearance_settings_cubit.dart';

@immutable
sealed class AppearanceSettingsState {}

final class AppearanceSettingsInitial extends AppearanceSettingsState {}

final class AppearanceSettingsGetLoading extends AppearanceSettingsState {}

final class AppearanceSettingsGetSuccess extends AppearanceSettingsState {
  final AppearanceSettingsModel appearanceSettings;

  AppearanceSettingsGetSuccess({required this.appearanceSettings});
}

final class AppearanceSettingsGetFailure extends AppearanceSettingsState {
  final String errorMessage;

  AppearanceSettingsGetFailure({required this.errorMessage});
}

///////////////////
final class AppearanceSettingsUpdateLoading extends AppearanceSettingsState {}

final class AppearanceSettingsUpdateSuccess extends AppearanceSettingsState {
  final String successMessage;
  AppearanceSettingsUpdateSuccess({required this.successMessage});
}

final class AppearanceSettingsUpdateFailure extends AppearanceSettingsState {
  final String errorMessage;
  AppearanceSettingsUpdateFailure({required this.errorMessage});
}
