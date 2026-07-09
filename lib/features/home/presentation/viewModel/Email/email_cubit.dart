import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/home/presentation/viewModel/mail_Class.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
part 'email_state.dart';

class EmailCubit extends Cubit<EmailState> {
  EmailCubit() : super(EmailInitial());
  Future<void> sendEmail({
    required String api,
    String? schuduleTime,
    required List<String> to,
    List<String>? cc,
    List<String>? bcc,
    required String subject,
    required String body,
    required String token,
  }) async {
    emit(EmailSendLoading());
    try {
      final url = Uri.parse('$baseUrl/emails/$api');
      log(to.toString());
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'to': to,
          if (cc != null) 'cc': cc,
          if (bcc != null) 'bcc': bcc,
          'subject': subject,
          'body': body,
          if (api == 'schedule') 'scheduled_at': schuduleTime,
        }),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200 || response.statusCode == 201) {
        // final responseBody = jsonDecode(response.body);
        // final sucessMessage = responseBody['messages'];
        emit(
          EmailSendSuccess(successMesssage: 'The email was sent successfully.'),
        );
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['error']['message'];
        emit(EmailSendFailure(errorMesssage: errorMessage));
        log('Error sending email: $errorMessage');
      }
    } catch (e) {
      log(e.toString());
      emit(EmailSendFailure(errorMesssage: 'Something went wrong'));
    }
  }

  ///////////////////////////////////////////////////////////////////////
  Future<void> sendEmailWithAttachments({
    required String api,
    String? schuduleTime,
    required List<String> to,
    List<String>? cc,
    List<String>? bcc,
    required List<PlatformFile> selectedFiles,
    required String subject,
    required String body,
    required String token,
  }) async {
    Dio? dio;
    emit(EmailSendLoading());
    try {
      FormData formData = FormData.fromMap({
        'to': to,
        if (cc != null) 'cc': cc,
        if (bcc != null) 'bcc': bcc,
        'subject': subject,
        'body': body,
        if (api == 'schedule') 'scheduled_at': schuduleTime,
        // if (selectedFiles!.isNotEmpty)
        //   "file_path": await MultipartFile.fromFile(
        //     selectedFiles[0].path!,
        //     filename: basename(selectedFiles[0].path!),
        //   ),
        if (selectedFiles.isNotEmpty)
          "attachments[]": await MultipartFile.fromFile(
            selectedFiles[0].path!,
            filename: basename(selectedFiles[0].path!),
          ),
      });

      // log(_fileproviderused[0].name.toString());

      // log(formData.fields.toString());

      BaseOptions options = BaseOptions(
        baseUrl: baseUrl,
        receiveDataWhenStatusError: true,
        // to recieve some  info about the error occurred
        connectTimeout: const Duration(seconds: 200),
        //20 seconds
        receiveTimeout: const Duration(seconds: 200),
      );

      dio = Dio(options);

      // Send POST request
      Response response = await dio.post(
        '/emails/$api',
        data: formData,
        options: Options(
          headers: {
            // "Content-Type": "multipart/form-data",
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
          },
        ),
      );

      // final Map<String, dynamic> loadeddata = json.decode();
      log(response.statusCode.toString());
      if (response.statusCode == 200 || response.statusCode == 201) {
        // final responseBody = response.data;
        // final sucessMessage = responseBody['messages'];
        emit(
          EmailSendSuccess(successMesssage: 'The email was sent successfully.'),
        );
      } else {
        final responseBody = jsonDecode(response.data);
        final errorMessage = responseBody['error']['message'];
        emit(EmailSendFailure(errorMesssage: errorMessage));
        log("Upload Failed: ${response.statusMessage}");
      }
      if (selectedFiles.isNotEmpty) {
        log("Uploading file: ${selectedFiles.map((e) => e.name).join(", ")}");
      } else {
        log("No file selected for upload.");
      }
    } catch (e) {
      if (e is DioException) {
        emit(EmailSendFailure(errorMesssage: "${e.response?.data}"));
        log("DioException: ${e.response?.data}");
      } else {
        emit(EmailSendFailure(errorMesssage: e.toString()));
        log("Unexpected error: $e");
      }
    }
  }

  ///////////////////////////////////////////////
  Future<void> emailsListGet({
    required String token,
    required String filter,
    String search = '',
  }) async {
    emit(EmailGetLoading());

    try {
      final url = Uri.parse(
        '$baseUrl/emails?folder=$filter&search=$search&per_page=20',
      );

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      log(response.statusCode.toString());

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final List<dynamic> emailsData = responseBody['data'];

        final List<EmailModel> emailsList = EmailModel.fromList(emailsData);

        emit(EmailGetSuccess(emailsList: emailsList));

        log(emailsList.length.toString());
      } else {
        final errorMessage =
            responseBody['message'] ?? 'Failed to fetch emails';

        emit(EmailGetFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());

      emit(
        EmailGetFailure(
          errorMessage: 'An error occurred while fetching emails.',
        ),
      );
    }
  }

  Future<void> markEmailUpdate({
    required String id,
    required String token,
  }) async {
    log(id);
    // emit(EmailSendLoading());
    try {
      final url = Uri.parse('$baseUrl/emails/$id/read');
      //log(url.toString());
      final response = await http.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'is_read': true}),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        // final responseBody = jsonDecode(response.body);
        // final sucessMessage = responseBody['messages'];
        // emit(
        //   EmailSendSuccess(successMesssage: 'The email was sent successfully.'),
        // );
      } else {
        // final responseBody = jsonDecode(response.body);
        // final errorMessage = responseBody['error']['message'];
        // emit(EmailSendFailure(errorMesssage: errorMessage));
        // log('Error sending email: $errorMessage');
      }
    } catch (e) {
      log(e.toString());
      //emit(EmailSendFailure(errorMesssage: 'Something went wrong'));
    }
  }

  Future<void> deleteEmailUpdate({
    required String id,
    required String token,
  }) async {
    log(id);
    // emit(EmailSendLoading());
    try {
      final url = Uri.parse('$baseUrl/emails/$id');
      //log(url.toString());
      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final sucessMessage = responseBody['message'];
        emit(EmailDeleteSuccess(successMesssage: sucessMessage));
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['error']['message'];
        emit(EmailDeleteFailure(errorMesssage: errorMessage));
        log('Error sending email: $errorMessage');
      }
    } catch (e) {
      log(e.toString());
      emit(EmailDeleteFailure(errorMesssage: 'Something went wrong'));
    }
  }

  /////////////////////////////////////////////////
  Future<void> emailSingleGet({
    required String token,
    required String id,
  }) async {
    emit(EmailSingleGetLoading());

    try {
      final url = Uri.parse('$baseUrl/emails/$id');

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      log(response.statusCode.toString());

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final emailsData = responseBody['data'];

        final EmailSingleModel email = EmailSingleModel.fromJson(emailsData);

        emit(EmailSingleGetSuccess(email: email));

        // log(emailsData.toString());
      } else {
        final errorMessage =
            responseBody['error']['message'] ?? 'Failed to fetch emails';

        emit(EmailGetFailure(errorMessage: errorMessage));
      }
    } catch (e) {
      log(e.toString());

      emit(
        EmailGetFailure(
          errorMessage: 'An error occurred while fetching emails.',
        ),
      );
    }
  }

  Future<void> starEmailUpdate({
    required String id,
    required String token,
    required bool stared,
  }) async {
    log(id);
    // emit(EmailSendLoading());
    try {
      final url = Uri.parse('$baseUrl/emails/$id/star');
      //log(url.toString());
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'is_starred': stared}),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final sucessMessage = responseBody['messages'];
        emit(
          EmailStarSuccess(
            successMesssage:
                sucessMessage ?? 'The email was stared successfully.',
          ),
        );
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['error']['message'];
        emit(EmailStarFailure(errorMesssage: errorMessage));
        log('Error sending email: $errorMessage');
      }
    } catch (e) {
      log(e.toString());
      emit(EmailStarFailure(errorMesssage: 'Something went wrong'));
    }
  }
}
