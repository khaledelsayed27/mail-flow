import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/models/reading_pref_Model.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
part 'reading_prefs_state.dart';

class ReadingPrefsCubit extends Cubit<ReadingPrefsState> {
  ReadingPrefsCubit() : super(ReadingPrefsInitial());
  Future<void> readingPrefsSettingsGet({required String token}) async {
    //log(referanceCode);
    emit(ReadingPrefsGetLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/reading');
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

        final settingsClassList = ReadingPreferencesModel.fromjson(
          settingsData,
        );

        emit(ReadingPrefsGetSuccess(readingPrefs: settingsClassList));

        log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['errors']['message'] ??
            'Failed to fetch reading preferences';
        emit(ReadingPrefsGetFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        ReadingPrefsGetFailure(
          errorMessage: 'An error occurred while fetching reading preferences',
        ),
      );
    }
  }

  Future<void> readingPrefsUpdate({
    required String token,
    required bool autoMark,
    required bool showSnippets,
    required bool readReceipts,
  }) async {
    //log(referanceCode);
    emit(ReadingPrefsUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/reading');
      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'auto_mark_as_read': autoMark,
          'show_snippets': showSnippets,
          'read_receipts': readReceipts,
        }),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ??
            'Reading preferences updated successfully';

        emit(ReadingPrefsUpdateSuccess(successMessage: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update reading preferences';
        log(errorMessage);
        emit(ReadingPrefsUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        ReadingPrefsUpdateFailure(
          errorMessage: 'Failed to update reading preferences',
        ),
      );
    }
  }
}
