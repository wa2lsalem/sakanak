import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sakanak_app/features/auth/data/models/forgot_password_model.dart';
import 'package:sakanak_app/features/auth/data/models/send_otp_model.dart';
import 'package:sakanak_app/features/auth/data/models/verfiy_password_model.dart';
import 'package:sakanak_app/features/auth/data/repos/user_repository.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final AuthRepository repository;

  ResetPasswordCubit({required this.repository})
    : super(ResetPasswordInitial());

  Future<void> forgotPassword({required String email}) async {
    emit(ResetPasswordLoading());

    final response = await repository.forgotPassword(email: email);
    response.fold(
      (err) => emit(ResetPasswordFailure(err: err.message)),
      (forgotPasswordModel) =>
          emit(ForgotPasswordSucces(forgotPasswordModel: forgotPasswordModel)),
    );
  }

  Future<void> sendOtp({required String email, required String code}) async {
    final response = await repository.sendOtp(email: email, code: code);
    response.fold(
      (err) => emit(ResetPasswordFailure(err: err.message)),
      (sendOtpModel) => emit(SendOtpSucces(sendOtpModel: sendOtpModel)),
    );
  }

  Future<void> verifyPassword({
    required String email,
    required String resetToken,
    required String Password,
    required String confirmPassword,
  }) async {
    final response = await repository.verifyPassword(
      email: email,
      resetToken: resetToken,
      password: Password,
      confirmPassword: confirmPassword,
    );

    response.fold(
      (err) => emit(ResetPasswordFailure(err: err.message)),
      (verfiyPasswordModel) =>
          emit(VerifyPasswordSucces(verfiyPasswordModel: verfiyPasswordModel)),
    );
  }
}
