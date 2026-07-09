part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLogInLoading extends AuthState {}

final class AuthLogInSuccess extends AuthState {}

final class AuthLogInFailure extends AuthState {
  final String errorMesssage;
  AuthLogInFailure({required this.errorMesssage});
}

/////////////////////////////////////////////
final class AuthSignUpLoading extends AuthState {}

final class AuthSignUpSuccess extends AuthState {
  final String successMesssage;
  AuthSignUpSuccess({required this.successMesssage});
}

final class AuthSignUpFailure extends AuthState {
  final String errorMesssage;
  AuthSignUpFailure({required this.errorMesssage});
}
////////////////////////////////////////////

final class AuthForgetPassLoading extends AuthState {}

final class AuthForgetPassSuccess extends AuthState {
  final String successMesssage;
  AuthForgetPassSuccess({required this.successMesssage});
}

final class AuthForgetPassFailure extends AuthState {
  final String errorMesssage;
  AuthForgetPassFailure({required this.errorMesssage});
}

///////////////////////////////////////////////////
final class AuthUserInfoLoading extends AuthState {}

final class AuthUserInfoSuccess extends AuthState {
  final UserInfoModel userinfo;
  AuthUserInfoSuccess({required this.userinfo});
}

final class AuthUserInfoFailure extends AuthState {
  final String errorMesssage;
  AuthUserInfoFailure({required this.errorMesssage});
}

////////////////////////////////
final class AuthLogInGoogleLoading extends AuthState {}

final class AuthLogInGoogleSuccess extends AuthState {}

final class AuthLogInGoogleFailure extends AuthState {
  final String errorMesssage;
  AuthLogInGoogleFailure({required this.errorMesssage});
}
