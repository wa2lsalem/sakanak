import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakanak_app/core/cache/cache_helper.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/utils/validator/form_validator.dart';
import 'package:sakanak_app/features/auth/logic/cubit_login/login_cubit.dart';
import 'package:sakanak_app/features/home/presentation/views/home_screen.dart';

import 'custom_align_widget.dart';
import 'custom_button_widget.dart';
import 'custom_text_form_field.dart';
import 'password_action.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool isPasswordHidden = false;
  GlobalKey<FormState> loginKey = GlobalKey();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              backgroundColor: AppColors.redColor,
            ),
          );
          log(state.error);
        }
        if (state is LoginSuccess) {
          CacheHelper().saveData(key: 'token', value: state.model.data!.token);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.model.message),
              backgroundColor: AppColors.primaryColor,
            ),
          );
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen()),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<LoginCubit>();

        return Form(
          key: loginKey,
          child: Column(
            children: [
              CustomAlign(
                text: 'مرحبا بعودتك ',
                textStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              CustomAlign(text: 'بريدك الالكتروني'),
              const SizedBox(height: 10),
              CustomTextFormField(
                controller: email,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: FormValidator.emailValidator,
                hintText: 'ادخل بريدك الالكتروني   ',
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 22),
              CustomAlign(text: 'كلمه المرور'),
              const SizedBox(height: 10),

              CustomTextFormField(
                hintText: 'ادخل كلمه المرور',
                controller: password,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: FormValidator.passwordValidator,
                obscureText: isPasswordHidden,
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordHidden
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () {
                    setState(() {
                      isPasswordHidden = !isPasswordHidden;
                    });
                  },
                ),
              ),
              PasswordAction(
                onRememberChanged: (value) {
                  rememberMe = value;
                },
              ),
              const SizedBox(height: 12),
              state is LoginLoading
                  ? CircularProgressIndicator()
                  : CustomButtonWidget(
                      ontap: () {
                        if (loginKey.currentState!.validate()) {
                          cubit.loginUser(
                            email: email.text,
                            password: password.text,
                            rememberMe: rememberMe,
                          );
                        }
                      },
                      text: 'تسجيل الدخول',
                      color: AppColors.primaryColor,
                      textColor: Colors.white,
                    ),
            ],
          ),
        );
      },
    );
  }
}
