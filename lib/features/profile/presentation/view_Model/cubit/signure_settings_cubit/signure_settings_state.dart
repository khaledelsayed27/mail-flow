part of 'signure_settings_cubit.dart';

@immutable
sealed class SignureSettingsState {}

final class SignureSettingsInitial extends SignureSettingsState {}

final class SignureSettingsGetSuccess extends SignureSettingsState {
  final SignureSettingsModel signure;

  SignureSettingsGetSuccess({required this.signure});
}

final class SignureSettingsGetFailure extends SignureSettingsState {
  final String errorMessage;
  SignureSettingsGetFailure({required this.errorMessage});
}

////////////////////////////////////////////
final class SignureSettingsUpdateLoading extends SignureSettingsState {}

final class SignureSettingsUpdateSuccess extends SignureSettingsState {
  final String successmessage;
  SignureSettingsUpdateSuccess({required this.successmessage});
}

final class SignureSettingsUpdateFailure extends SignureSettingsState {
  final String errorMessage;
  SignureSettingsUpdateFailure({required this.errorMessage});
}
