import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/models/personal_info_Model.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
part 'profile_settings_state.dart';

class ProfileSettingsCubit extends Cubit<ProfileSettingsState> {
  ProfileSettingsCubit() : super(ProfileSettingsInitial());
  Future<void> personalInfoSettingsGet({required String token}) async {
    //log(referanceCode);
    emit(ProfileSettingsGetLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/profile');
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

        final settingsClassList = PersonalInfoModel.fromjson(settingsData);

        emit(ProfileSettingsGetSuccess(personalInfo: settingsClassList));

        log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['errors']['message'];
        emit(ProfileSettingsGetFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        ProfileSettingsGetFailure(errorMessage: 'Failed to get personal info'),
      );
    }
  }

  Future<void> personalInfoSettingsUpdate({
    required String token,
    required String displayName,
    required String email,
  }) async {
    //log(referanceCode);
    emit(ProfileSettingsUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/profile');
      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'display_name': displayName, 'email': email}),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ??
            'Personal Information updated successfully';

        emit(ProfileSettingsUpdateSuccess(successMessage: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update personal information';
        log(errorMessage);
        emit(ProfileSettingsUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        ProfileSettingsUpdateFailure(
          errorMessage: 'Failed to update personal information',
        ),
      );
    }
  }
}
