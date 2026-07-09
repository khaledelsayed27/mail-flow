import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:mail_flow/core/strings.dart';
import 'package:mail_flow/features/authh/presentation/viewModel/Models/user_Info_Model.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  String token = '';
  Future<void> userLogIn({
    required String email,
    required String password,
  }) async {
    emit(AuthLogInLoading());
    try {
      final url = Uri.parse('$baseUrl/login');
      //log(url.toString());
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200 || response.statusCode == 201) {
        emit(AuthLogInSuccess());
        final responseBody = jsonDecode(response.body);
        token = responseBody['data']['token'];
        log('token = $token');
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['error']['message'];
        emit(AuthLogInFailure(errorMesssage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(AuthLogInFailure(errorMesssage: 'Something went wrong'));
    }
  }

  //////////////////////////////////////////
  Future<void> uploadData({
    required String name,
    required String email,
    required String password,
    required String passwordconfirm,
  }) async {
    Dio? dio;
    emit(AuthSignUpLoading());
    try {
      // Create form data
      FormData formData = FormData.fromMap({
        "name": name,
        "email": email,
        "password": password,
        "password_confirmation": passwordconfirm,
      });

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
        '/register',
        data: formData,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );
      log(response.statusCode.toString());

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = response.data;
        // log(responseBody.toString());
        final successMessage = responseBody['message'];
        emit(AuthSignUpSuccess(successMesssage: successMessage));
      } else {
        final responseBody = response.data;
        // log(responseBody.toString());
        final errorMessage = responseBody['error']['message'];
        emit(AuthSignUpFailure(errorMesssage: errorMessage));
      }
    } catch (e) {
      if (e is DioException) {
        emit(AuthSignUpFailure(errorMesssage: "${e.response?.data}"));
        log("DioException: ${e.response?.data}");
      } else {
        emit(AuthSignUpFailure(errorMesssage: "Unexpected error: $e"));
        log("Unexpected error: $e");
      }
    }
  }

  ////////////////////////////////
  Future<void> forgetUserPassword({required String email}) async {
    log(email);
    emit(AuthForgetPassLoading());
    try {
      final url = Uri.parse('$baseUrl/forgot-password');
      //log(url.toString());
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );
      log(response.statusCode.toString());
      //if (!mounted) return;
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final sucessMessage = responseBody['messages'][0];
        emit(AuthForgetPassSuccess(successMesssage: sucessMessage));
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['errors'][0];
        emit(AuthForgetPassFailure(errorMesssage: errorMessage));
      }
    } catch (e) {
      emit(AuthForgetPassFailure(errorMesssage: 'Something went wrong'));
    }
  }

  ////////////////////////////////
  Future<void> sendMailConfigToApi({
    required String email,
    required String imaphost,
    required String imapport,
    required String imapencryption,
    required String imapusername,
    required String imappassword,
    required String smtphost,
    required String smtpport,
    required String smtpencryption,
    required String smtpusername,
    required String smtppassword,
  }) async {
    try {
      emit(AuthForgetPassLoading());
      log(imapusername);
      // final prefs = await SharedPreferences.getInstance();

      // final email = prefs.getString('email');
      // final password = prefs.getString('pass');

      // if (email == null || password == null) {
      //   log("Email or password not found");
      //   return;
      // }

      /// Generate config automatically
      // final config = MailConfigService.detectMailServers(email, password);

      /// API URL
      final url = Uri.parse('$baseUrl/save-imap-smtp');

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'email': email,
          'imap_host': imaphost,
          'imap_port': imapport,
          'imap_encryption': imapencryption,
          'imap_username': imapusername,
          'imap_password': imappassword,
          'smtp_host': smtphost,
          'smtp_port': smtpport,
          'smtp_encryption': smtpencryption,
          'smtp_username': smtpusername,
          'smtp_password': smtppassword,
        }),
        //body: jsonEncode(config),
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200 || response.statusCode == 201) {
        // log("Mail config sent successfully");
        final responseBody = jsonDecode(response.body);
        final successMessage = responseBody['message'];
        emit(AuthForgetPassSuccess(successMesssage: successMessage));
        log(successMessage);
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['error']['message'];
        emit(AuthForgetPassFailure(errorMesssage: errorMessage));
        log(errorMessage);
      }
    } catch (e) {
      log("Error:");
      log(e.toString());
    }
  }

  ////////////////////////////////////////////////////
  Future<void> loginWithGoogle() async {
    emit(AuthLogInGoogleLoading());
    try {
      final String authUrl = "$baseUrl/auth/google/redirect";

      final result = await FlutterWebAuth2.authenticate(
        url: authUrl,

        callbackUrlScheme: "nexusmailflow",
      );

      log("CALLBACK RESULT:");
      log(result);

      /// Example received:
      ///
      /// nexusmailflow://login?token=abc123

      final uri = Uri.parse(result);

      final tokenapi = uri.queryParameters["token"];
      token = tokenapi ?? '';
      emit(AuthLogInGoogleSuccess());
      log("JWT TOKEN:");
      log(tokenapi.toString());

      if (tokenapi == null) {
        emit(AuthLogInGoogleFailure(errorMesssage: 'LOGIN ERROR'));
        throw Exception("No token received");
      }

      log("LOGIN SUCCESS");
    } catch (e) {
      log("LOGIN ERROR:");
      emit(AuthLogInGoogleFailure(errorMesssage: e.toString()));
      log(e.toString());
    }
  }

  Future<void> loginWithMicrosoft() async {
    emit(AuthLogInGoogleLoading());
    try {
      final String authUrl = "$baseUrl/auth/microsoft/redirect";

      final result = await FlutterWebAuth2.authenticate(
        url: authUrl,

        callbackUrlScheme: "nexusmailflow",
      );

      log("CALLBACK RESULT:");
      log(result);

      /// Example received:
      ///
      /// nexusmailflow://login?token=abc123

      final uri = Uri.parse(result);

      final tokenapi = uri.queryParameters["token"];
      token = tokenapi ?? '';
      emit(AuthLogInGoogleSuccess());
      log("JWT TOKEN:");
      log(tokenapi.toString());

      if (tokenapi == null) {
        emit(AuthLogInGoogleFailure(errorMesssage: 'LOGIN ERROR'));
        throw Exception("No token received");
      }

      log("LOGIN SUCCESS");
    } catch (e) {
      log("LOGIN ERROR:");
      emit(AuthLogInGoogleFailure(errorMesssage: e.toString()));
      log(e.toString());
    }
  }

  Future<void> authLogOut({required String token}) async {
    emit(AuthLogInLoading());
    try {
      final url = Uri.parse('$baseUrl/logout');
      //log(url.toString());
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200 || response.statusCode == 201) {
        emit(AuthLogInSuccess());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['error']['message'];
        emit(AuthLogInFailure(errorMesssage: errorMessage));
        log('Error sending email: $errorMessage');
      }
    } catch (e) {
      log(e.toString());
      emit(AuthLogInFailure(errorMesssage: 'Something went wrong'));
    }
  }

  Future<void> userInfoSettingsGet({required String token}) async {
    //log(referanceCode);
    emit(AuthUserInfoLoading());
    try {
      final url = Uri.parse('$baseUrl/user');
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

        final settingsClassList = UserInfoModel.fromjson(settingsData);

        emit(AuthUserInfoSuccess(userinfo: settingsClassList));

        // log(settingsData.toString());
      } else {
        final responseBody = jsonDecode(response.body);
        final errorMessage = responseBody['errors']['message'];
        emit(AuthUserInfoFailure(errorMesssage: errorMessage));
      }
    } catch (e) {
      log(e.toString());
      emit(AuthUserInfoFailure(errorMesssage: 'Failed to get personal info'));
    }
  }
}
