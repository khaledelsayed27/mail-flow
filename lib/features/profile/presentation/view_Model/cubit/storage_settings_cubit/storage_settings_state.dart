part of 'storage_settings_cubit.dart';

@immutable
sealed class StorageSettingsState {}

final class StorageSettingsInitial extends StorageSettingsState {}

final class StorageSettingsGetLoading extends StorageSettingsState {}

final class StorageSettingsGetSuccess extends StorageSettingsState {
  final StorageSettingsModel storageSettings;

  StorageSettingsGetSuccess({required this.storageSettings});
}

final class StorageSettingsGetFailure extends StorageSettingsState {
  final String errorMessage;
  StorageSettingsGetFailure({required this.errorMessage});
}

//////////////////////////////////////
final class StorageSettingsUpdateLoading extends StorageSettingsState {}

final class StorageSettingsUpdateSuccess extends StorageSettingsState {
  final String successmessage;
  StorageSettingsUpdateSuccess({required this.successmessage});
}

final class StorageSettingsUpdateFailure extends StorageSettingsState {
  final String errorMessage;
  StorageSettingsUpdateFailure({required this.errorMessage});
}
