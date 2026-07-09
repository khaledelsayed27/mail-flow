import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/models/storage_Settings_Model.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
part 'storage_settings_state.dart';

class StorageSettingsCubit extends Cubit<StorageSettingsState> {
  StorageSettingsCubit() : super(StorageSettingsInitial());
  Future<void> storageSettingsGet({required String token}) async {
    //log(referanceCode);
    emit(StorageSettingsGetLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/storage');
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);

        final settingsData = responseBody['data'];

        final settingsClassList = StorageSettingsModel.fromjson(settingsData);

        emit(StorageSettingsGetSuccess(storageSettings: settingsClassList));

        //log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['errors']['message'] ??
            'Failed to fetch storage settings.';
        emit(StorageSettingsGetFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        StorageSettingsGetFailure(
          errorMessage: "An error occurred while fetching storage settings.",
        ),
      );
    }
  }

  Future<void> storageSettingsUpdate({
    required String token,
    required bool autoDeleteTrash,
  }) async {
    //log(referanceCode);
    emit(StorageSettingsUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/storage');
      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'auto_empty_trash': autoDeleteTrash}),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ?? 'Storage settings updated successfully';

        emit(StorageSettingsUpdateSuccess(successmessage: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update storage settings';
        log(errorMessage);
        emit(StorageSettingsUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        StorageSettingsUpdateFailure(
          errorMessage: 'Failed to update storage settings',
        ),
      );
    }
  }
}
