import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/models/signure_Model.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
part 'signure_settings_state.dart';

class SignureSettingsCubit extends Cubit<SignureSettingsState> {
  SignureSettingsCubit() : super(SignureSettingsInitial());
  Future<void> signureSettingsGet({required String token}) async {
    //log(referanceCode);
    try {
      final url = Uri.parse('$baseUrl/settings/signature');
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

        final settingsClassList = SignureSettingsModel.fromjson(settingsData);

        emit(SignureSettingsGetSuccess(signure: settingsClassList));

        //log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['errors']['message'] ??
            'Failed to fetch storage settings.';
        emit(SignureSettingsGetFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        SignureSettingsGetFailure(
          errorMessage: "An error occurred while fetching storage settings.",
        ),
      );
    }
  }

  Future<void> signureSettingsUpdate({
    required String token,
    required String signure,
  }) async {
    //log(referanceCode);
    emit(SignureSettingsUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/signature');
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'signature': signure}),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ?? 'Storage settings updated successfully';

        emit(SignureSettingsUpdateSuccess(successmessage: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update storage settings';
        log(errorMessage);
        emit(SignureSettingsUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        SignureSettingsUpdateFailure(
          errorMessage: 'Failed to update storage settings',
        ),
      );
    }
  }
}
