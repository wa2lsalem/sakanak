import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakanak_app/core/api/dio_consumer.dart';
import 'package:sakanak_app/core/widgets/divider_widget.dart';
import 'package:sakanak_app/core/widgets/social_login_button.dart';
import 'package:sakanak_app/features/auth/data/repos/user_repository.dart';
import 'package:sakanak_app/features/auth/logic/cubit_login/login_cubit.dart';

import '../../../core/widgets/dont_have_account.dart';
import '../../../core/widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(
        authRepository: AuthRepository(api: DioConsumer(dio: Dio())),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text('تسجيل الدخول'), centerTitle: true),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 20),
                LoginForm(),
                const SizedBox(height: 12),
                DividerWidget(),
                const SizedBox(height: 12),
                SocialLoginButtons(),
                const SizedBox(height: 12),
                DontHaveAccountWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
