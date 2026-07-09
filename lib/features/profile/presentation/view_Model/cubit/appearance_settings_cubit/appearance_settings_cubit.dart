import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/models/appearance_Settings_Model.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
part 'appearance_settings_state.dart';

class AppearanceSettingsCubit extends Cubit<AppearanceSettingsState> {
  AppearanceSettingsCubit() : super(AppearanceSettingsInitial());
  Future<void> appearanceSettingsGet({required String token}) async {
    log(token);
    emit(AppearanceSettingsGetLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/appearance');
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

        final settingsClassList = AppearanceSettingsModel.fromjson(
          settingsData,
        );

        emit(
          AppearanceSettingsGetSuccess(appearanceSettings: settingsClassList),
        );

        log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['errors']['message'] ??
            'Failed to fetch appearance settings.';
        emit(AppearanceSettingsGetFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        AppearanceSettingsGetFailure(
          errorMessage: "An error occurred while fetching appearance settings.",
        ),
      );
    }
  }

  Future<void> appearanceSettingsUpdate({
    required String token,
    required bool darkMode,
    required String language,
  }) async {
    log(language);
    emit(AppearanceSettingsUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/appearance');
      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'dark_mode': darkMode, 'language': language}),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ??
            'Appearance settings updated successfully';

        emit(AppearanceSettingsUpdateSuccess(successMessage: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update appearance settings';
        log(errorMessage);
        emit(AppearanceSettingsUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        AppearanceSettingsUpdateFailure(
          errorMessage: 'Failed to update appearance settings',
        ),
      );
    }
  }
}
