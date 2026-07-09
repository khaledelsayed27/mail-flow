part of 'reading_prefs_cubit.dart';

@immutable
sealed class ReadingPrefsState {}

final class ReadingPrefsInitial extends ReadingPrefsState {}

final class ReadingPrefsGetLoading extends ReadingPrefsState {}

final class ReadingPrefsGetSuccess extends ReadingPrefsState {
  final ReadingPreferencesModel readingPrefs;
  ReadingPrefsGetSuccess({required this.readingPrefs});
}

final class ReadingPrefsGetFailure extends ReadingPrefsState {
  final String errorMessage;
  ReadingPrefsGetFailure({required this.errorMessage});
}

/////////////////////////////////////////
final class ReadingPrefsUpdateLoading extends ReadingPrefsState {}

final class ReadingPrefsUpdateSuccess extends ReadingPrefsState {
  final String successMessage;
  ReadingPrefsUpdateSuccess({required this.successMessage});
}

final class ReadingPrefsUpdateFailure extends ReadingPrefsState {
  final String errorMessage;
  ReadingPrefsUpdateFailure({required this.errorMessage});
}
