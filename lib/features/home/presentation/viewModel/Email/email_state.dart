part of 'email_cubit.dart';

@immutable
sealed class EmailState {}

final class EmailInitial extends EmailState {}

final class EmailSendLoading extends EmailState {}

final class EmailSendSuccess extends EmailState {
  final String successMesssage;
  EmailSendSuccess({required this.successMesssage});
}

final class EmailSendFailure extends EmailState {
  final String errorMesssage;
  EmailSendFailure({required this.errorMesssage});
}

///////////////////////////////
final class EmailGetLoading extends EmailState {}

final class EmailGetSuccess extends EmailState {
  final List<EmailModel> emailsList;
  EmailGetSuccess({required this.emailsList});
}

final class EmailGetFailure extends EmailState {
  final String errorMessage;
  EmailGetFailure({required this.errorMessage});
}

///////////////////////////////////////////
final class EmailDeleteSuccess extends EmailState {
  final String successMesssage;
  EmailDeleteSuccess({required this.successMesssage});
}

final class EmailDeleteFailure extends EmailState {
  final String errorMesssage;
  EmailDeleteFailure({required this.errorMesssage});
}

/////////////////
final class EmailSingleGetLoading extends EmailState {}

final class EmailSingleGetSuccess extends EmailState {
  final EmailSingleModel email;
  EmailSingleGetSuccess({required this.email});
}

final class EmailSingleGetFailure extends EmailState {
  final String errorMessage;
  EmailSingleGetFailure({required this.errorMessage});
}

///////////////////////////////////////
final class EmailStarSuccess extends EmailState {
  final String successMesssage;
  EmailStarSuccess({required this.successMesssage});
}

final class EmailStarFailure extends EmailState {
  final String errorMesssage;
  EmailStarFailure({required this.errorMesssage});
}
