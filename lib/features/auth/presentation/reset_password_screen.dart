import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/utils/validator/form_validator.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/core/widgets/custom_text_form_field.dart';
import 'package:sakanak_app/features/auth/logic/cubit_reset_pass/reset_password_cubit.dart';
import 'package:sakanak_app/features/auth/presentation/otp_resend_screen.dart';
import 'package:sakanak_app/features/auth/presentation/widgets/header_reset_password.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  TextEditingController email = TextEditingController();
  GlobalKey<FormState> key = GlobalKey();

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
        if (state is ForgotPasswordSucces) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.forgotPasswordModel.message),
              backgroundColor: AppColors.primaryColor,
            ),
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OtpResendScreen(email: email.text),
            ),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<ResetPasswordCubit>();
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'اعادة تعيين كلمة المرور',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
            ),
          ),
          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Form(
                key: key,
                child: Column(
                  children: [
                    HeaderResetPassword(
                      text:
                          'يرجى إدخال البريد الإلكتروني المرتبط بحسابك، وسنقوم بإرسال رابط\n لإعادة تعيين كلمة المرور إلى بريدك الإلكتروني.',
                    ),
                    SizedBox(height: 48.h),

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
                    SizedBox(height: 24.h),
                    state is ResetPasswordLoading
                        ? CircularProgressIndicator()
                        : CustomButtonWidget(
                            text: 'ارسال',
                            ontap: () {
                              if (key.currentState!.validate()) {
                                cubit.forgotPassword(email: email.text);
                              }
                            },
                          ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
