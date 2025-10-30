import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakanak_app/core/api/dio_consumer.dart';
import 'package:sakanak_app/core/widgets/signup_form.dart';
import 'package:sakanak_app/features/auth/data/repos/user_repository.dart';
import 'package:sakanak_app/features/auth/logic/cubit_register/register_cubit.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(
        repository: AuthRepository(api: DioConsumer(dio: Dio())),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text('انشاء الحساب'), centerTitle: true),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(children: [SignupForm()]),
          ),
        ),
      ),
    );
  }
}
