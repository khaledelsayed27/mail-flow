import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/models/sending_prefs_Model.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
part 'sending_prefs_state.dart';

class SendingPrefsCubit extends Cubit<SendingPrefsState> {
  SendingPrefsCubit() : super(SendingPrefsInitial());
  Future<void> sendingPrefsSettingsGet({required String token}) async {
    //log(referanceCode);
    emit(SendingPrefsGetLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/sending');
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

        final settingsClassList = SendingPrefsModel.fromjson(settingsData);

        emit(SendingPrefsGetSuccess(sendingPrefs: settingsClassList));

        //log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['errors']['message'] ??
            'Failed to fetch sending preferences.';
        emit(SendingPrefsGetFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        SendingPrefsGetFailure(
          errorMessage: "An error occurred while fetching sending preferences.",
        ),
      );
    }
  }

  Future<void> sendingPrefsUpdate({
    required String token,
    required bool defaultReply,
    required int undoSendDelay,
    required int emailsPerPage,
  }) async {
    //log(referanceCode);
    emit(SendingPrefsUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/sending');
      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'default_reply_all': defaultReply,
          'undo_send_delay': undoSendDelay,
          'emails_per_page': emailsPerPage,
        }),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ??
            'Sending preferences updated successfully';

        emit(SendingPrefsUpdateSuccess(successMessage: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update sending preferences';
        log(errorMessage);
        emit(SendingPrefsUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        SendingPrefsUpdateFailure(
          errorMessage: 'Failed to update sending preferences',
        ),
      );
    }
  }
}
