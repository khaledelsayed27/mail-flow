part of 'sending_prefs_cubit.dart';

@immutable
sealed class SendingPrefsState {}

final class SendingPrefsInitial extends SendingPrefsState {}

final class SendingPrefsGetLoading extends SendingPrefsState {}

final class SendingPrefsGetSuccess extends SendingPrefsState {
  final SendingPrefsModel sendingPrefs;

  SendingPrefsGetSuccess({required this.sendingPrefs});
}

final class SendingPrefsGetFailure extends SendingPrefsState {
  final String errorMessage;

  SendingPrefsGetFailure({required this.errorMessage});
}

////////////////////////////////////////////////////////////
final class SendingPrefsUpdateLoading extends SendingPrefsState {}

final class SendingPrefsUpdateSuccess extends SendingPrefsState {
  final String successMessage;
  SendingPrefsUpdateSuccess({required this.successMessage});
}

final class SendingPrefsUpdateFailure extends SendingPrefsState {
  final String errorMessage;
  SendingPrefsUpdateFailure({required this.errorMessage});
}
