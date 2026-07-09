part of 'profile_settings_cubit.dart';

@immutable
sealed class ProfileSettingsState {}

final class ProfileSettingsInitial extends ProfileSettingsState {}

final class ProfileSettingsGetLoading extends ProfileSettingsState {}

final class ProfileSettingsGetSuccess extends ProfileSettingsState {
  final PersonalInfoModel personalInfo;
  ProfileSettingsGetSuccess({required this.personalInfo});
}

final class ProfileSettingsGetFailure extends ProfileSettingsState {
  final String errorMessage;
  ProfileSettingsGetFailure({required this.errorMessage});
}

///////////////////////////
final class ProfileSettingsUpdateLoading extends ProfileSettingsState {}

final class ProfileSettingsUpdateSuccess extends ProfileSettingsState {
  final String successMessage;
  ProfileSettingsUpdateSuccess({required this.successMessage});
}

final class ProfileSettingsUpdateFailure extends ProfileSettingsState {
  final String errorMessage;
  ProfileSettingsUpdateFailure({required this.errorMessage});
}
