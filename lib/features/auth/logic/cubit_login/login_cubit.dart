import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakanak_app/core/utils/api_key.dart';
import 'package:sakanak_app/features/auth/data/models/login_model.dart';
import 'package:sakanak_app/features/auth/data/repos/user_repository.dart';

import '../../../../core/cache/cache_helper.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.authRepository}) : super(LoginInitial());
  final AuthRepository authRepository;

  loginUser({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    emit(LoginLoading());
    final respons = await authRepository.login(
      email: email,
      password: password,
    );

    respons.fold((err) => emit(LoginFailure(err.message)), (loginModel) async {
      if (loginModel.data == null) {
        emit(LoginFailure(loginModel.message));
      } else {
        if (rememberMe) {
          await CacheHelper().saveData(
            key: ApiKeys.token,
            value: loginModel.data!.token,
          );
        }
        emit(LoginSuccess(model: loginModel));
      }
    });
  }
}
