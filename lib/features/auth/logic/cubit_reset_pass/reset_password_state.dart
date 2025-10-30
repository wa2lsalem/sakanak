part of 'reset_password_cubit.dart';

@immutable
sealed class ResetPasswordState {}

final class ResetPasswordInitial extends ResetPasswordState {}

final class ResetPasswordLoading extends ResetPasswordState {}

final class ForgotPasswordSucces extends ResetPasswordState {
  final ForgotPasswordModel forgotPasswordModel;

  ForgotPasswordSucces({required this.forgotPasswordModel});
}

final class SendOtpSucces extends ResetPasswordState {
  final SendOtpModel sendOtpModel;

  SendOtpSucces({required this.sendOtpModel});
}

final class VerifyPasswordSucces extends ResetPasswordState {
  final VerfiyPasswordModel verfiyPasswordModel;

  VerifyPasswordSucces({required this.verfiyPasswordModel});
}

final class ResetPasswordFailure extends ResetPasswordState {
  final String err;

  ResetPasswordFailure({required this.err});
}
