import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/utils/validator/form_validator.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/core/widgets/custom_text_form_field.dart';
import 'package:sakanak_app/features/auth/logic/cubit_reset_pass/reset_password_cubit.dart';
import 'package:sakanak_app/features/auth/presentation/widgets/header_reset_password.dart';
import 'package:sakanak_app/features/home/presentation/views/home_screen.dart';

class EnterNewPassword extends StatefulWidget {
  const EnterNewPassword({super.key, required this.email, required this.token});
  final String email;
  final String token;

  @override
  State<EnterNewPassword> createState() => _EnterNewPasswordState();
}

class _EnterNewPasswordState extends State<EnterNewPassword> {
  GlobalKey<FormState> key = GlobalKey();
  bool isPasswordHidden = false;
  bool isConfirmPasswordHidden = false;
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        if (state is ResetPasswordFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.err,
                style: TextStyle(color: AppColors.redColor),
              ),
            ),
          );
        }
        if (state is VerifyPasswordSucces) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.verfiyPasswordModel.messge),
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
        final cubit = context.read<ResetPasswordCubit>();
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'تعيين كلمه مرور جديدة',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
            ),
          ),

          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Form(
              key: key,
              child: Column(
                children: [
                  HeaderResetPassword(
                    text:
                        'يرجى إدخال كلمة مرور جديدة لحسابك.\n احرص على اختيار كلمة مرور قوية تحتوي على أحرف كبيرة وصغيرة،\n أرقام، ورموز.',
                  ),
                  SizedBox(height: 24.h),
                  CustomAlign(text: 'كلمه المرور'),
                  CustomTextFormField(
                    validator: FormValidator.passwordValidator,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    hintText: 'ادخل كلمه المرور',
                    controller: password,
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
                  const SizedBox(height: 12),

                  CustomAlign(text: 'تاكيد كلمه المرور'),
                  CustomTextFormField(
                    validator: FormValidator.passwordValidator,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    hintText: 'ادخل كلمه المرور',
                    controller: confirmPassword,
                    obscureText: isConfirmPasswordHidden,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfirmPasswordHidden
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          isConfirmPasswordHidden = !isConfirmPasswordHidden;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 24.h),
                  state is ResetPasswordLoading
                      ? CircularProgressIndicator()
                      : CustomButtonWidget(
                          text: 'تأكيد',
                          ontap: () {
                            if (key.currentState!.validate()) {
                              cubit.verifyPassword(
                                email: widget.email,
                                resetToken: widget.token,
                                Password: password.text,
                                confirmPassword: confirmPassword.text,
                              );
                            }
                          },
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
