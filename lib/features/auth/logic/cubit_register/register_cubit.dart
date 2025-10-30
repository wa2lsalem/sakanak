import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakanak_app/core/cache/cache_helper.dart';
import 'package:sakanak_app/core/utils/api_key.dart';
import 'package:sakanak_app/features/auth/data/models/register_model.dart';
import 'package:sakanak_app/features/auth/data/models/register_request_model.dart';
import 'package:sakanak_app/features/auth/data/repos/user_repository.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository repository;

  RegisterCubit({required this.repository}) : super(RegisterInitial());

  Future<void> registerUser({required RegisterRequestModel modell}) async {
    emit(RegisterLoading());

    final response = await repository.register(model: modell);
    response.fold((err) => emit(RegisterFailure(err.message)), (
      registerModel,
    ) async {
      if (registerModel.data != null) {
        await CacheHelper().saveData(
          key: ApiKeys.token,
          value: registerModel.data!.token,
        );
        emit(RegisterSuccess(model: registerModel));
      } else {
        emit(RegisterFailure(registerModel.message));
      }
    });
  }
}
