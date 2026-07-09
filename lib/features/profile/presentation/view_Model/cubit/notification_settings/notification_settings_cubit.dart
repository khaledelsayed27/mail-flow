import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/profile/presentation/view_Model/models/notfication_settings_Model.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
part 'notification_settings_state.dart';

class NotificationSettingsCubit extends Cubit<NotificationSettingsState> {
  NotificationSettingsCubit() : super(NotificationSettingsInitial());
  Future<void> notificationSettingsGet({required String token}) async {
    //log(referanceCode);
    emit(NotificationSettingsLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/notifications');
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

        final settingsClassList = NotificationSettingsModel.fromjson(
          settingsData,
        );

        emit(NotificationSettingsSuccess(settings: settingsClassList));

        log(settingsData.toString());
      } else {
        // final responseBody = jsonDecode(response.body);
        // final errorMessage = responseBody['errors'][0];
        emit(NotificationSettingsFailure());
      }
    } catch (e) {
      log(e.toString());
      emit(NotificationSettingsFailure());
    }
  }

  Future<void> notificationChannelsUpdate({
    required String token,
    required bool pushNotifications,
    required bool emailAlerts,
    required bool alertSounds,
  }) async {
    //log(referanceCode);
    emit(NotificationChannelUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/notifications/channels');
      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'push': pushNotifications,
          'email': emailAlerts,
          'sound': alertSounds,
        }),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ??
            'Notification channels updated successfully';

        emit(NotificationChannelUpdateSuccess(message: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update notification channels';
        log(errorMessage);
        emit(NotificationChannelUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        NotificationChannelUpdateFailure(
          errorMessage: 'Failed to update notification channels',
        ),
      );
    }
  }

  Future<void> notificationEventsUpdate({
    required String token,
    required bool newEmail,
    required bool mentions,
    required bool scheduledEmailSent,
    required bool spamDetected,
  }) async {
    //log(referanceCode);
    emit(NotificationChannelUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/notifications/events');
      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'new_email': newEmail,
          'mentions': mentions,
          'scheduled_email_sent': scheduledEmailSent,
          'spam_detected': spamDetected,
        }),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ??
            'Notification events updated successfully';

        emit(NotificationChannelUpdateSuccess(message: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update notification events';
        log(errorMessage);
        emit(NotificationChannelUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        NotificationChannelUpdateFailure(
          errorMessage: 'Failed to update notification events',
        ),
      );
    }
  }

  Future<void> notificationQuietHoursUpdate({
    required String token,
    required bool enabled,
    required String from,
    required String to,
  }) async {
    //log(referanceCode);
    emit(NotificationChannelUpdateLoading());
    try {
      final url = Uri.parse('$baseUrl/settings/notifications/quiet-hours');
      final response = await http.patch(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'enabled': enabled, 'from': from, 'to': to}),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> settingsData = responseBody;
        final String successMessage =
            settingsData['message'] ??
            'Notification quiet hours updated successfully';

        emit(NotificationChannelUpdateSuccess(message: successMessage));
        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage =
            responseBody['error']['message'] ??
            'Error Failed to update notification quiet hours';
        log(errorMessage);
        emit(NotificationChannelUpdateFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(
        NotificationChannelUpdateFailure(
          errorMessage: 'Failed to update notification quiet hours',
        ),
      );
    }
  }
}
