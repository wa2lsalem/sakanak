import 'package:dartz/dartz.dart';
import 'package:sakanak_app/core/api/end_ponits.dart';
import 'package:sakanak_app/core/errors/error_model.dart';
import 'package:sakanak_app/core/errors/exceptions.dart';
import 'package:sakanak_app/features/auth/data/models/forgot_password_model.dart';
import 'package:sakanak_app/features/auth/data/models/login_model.dart';
import 'package:sakanak_app/features/auth/data/models/register_request_model.dart';
import 'package:sakanak_app/features/auth/data/models/send_otp_model.dart';
import 'package:sakanak_app/features/auth/data/models/verfiy_password_model.dart';

import '../../../../core/api/api_consumer.dart';
import '../models/register_model.dart';

class AuthRepository {
  final ApiConsumer api;

  AuthRepository({required this.api});

  Future<Either<ErrorModel, RegisterModel>> register({
    required RegisterRequestModel model,
  }) async {
    try {
      final response = await api.post(
        EndPoints.register,
        data: {
          'name': model.name,
          'second_name': model.secondName,
          'email': model.email,
          'password': model.password,
          'password_confirmation': model.confirmPassword,
          'phone': model.phone,
          'gender': model.gender,
          'date_of_birth': model.dateOfBirth,
        },
      );

      final registerModel = RegisterModel.fromJson(response);

      // لو السيرفر رجع أخطاء في الريسبونس (زي إيميل أو موبايل مكرر)
      if (registerModel.errors != null && registerModel.errors!.isNotEmpty) {
        // نرجع أول خطأ نصي واضح للمستخدم
        final firstError = registerModel.errors!.values.first;
        final errorMessage = firstError is List && firstError.isNotEmpty
            ? firstError.first
            : registerModel.message;
        return Left(errorMessage);
      }

      return Right(registerModel);
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(
        ErrorModel(message: "حدث خطأ غير متوقع أثناء التسجيل، حاول مرة تانية"),
      );
    }
  }

  Future<Either<ErrorModel, LoginModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await api.post(
        EndPoints.login,
        data: {'email': email, 'password': password},
      );

      return Right(LoginModel.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(message: "حدث خطأ غير متوقع، حاول مرة تانية"));
    }
  }

  Future<Either<ErrorModel, ForgotPasswordModel>> forgotPassword({
    required String email,
  }) async {
    try {
      final response = await api.post(
        EndPoints.forgotPasword,
        data: {'email': email},
      );
      return Right(ForgotPasswordModel.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(message: 'حصل مشكله يسطا'));
    }
  }

  Future<Either<ErrorModel, SendOtpModel>> sendOtp({
    required String email,
    required String code,
  }) async {
    try {
      final response = await api.post(
        EndPoints.sendOtp,
        data: {'email': email, 'verification_code': code},
      );
      return Right(SendOtpModel.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(message: 'حصل مشكله يسطا'));
    }
  }

  Future<Either<ErrorModel, VerfiyPasswordModel>> verifyPassword({
    required String email,
    required String resetToken,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await api.post(
        EndPoints.verifyPassword,
        data: {
          'email': email,
          'reset_token': resetToken,
          'password': password,
          'password_confirmation': confirmPassword,
        },
      );
      return Right(VerfiyPasswordModel.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(message: 'حصل مشكله يسطا'));
    }
  }
}
