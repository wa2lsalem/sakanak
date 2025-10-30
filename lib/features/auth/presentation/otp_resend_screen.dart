import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/utils/validator/form_validator.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/features/auth/logic/cubit_reset_pass/reset_password_cubit.dart';
import 'package:sakanak_app/features/auth/presentation/enter_new_password.dart';
import 'package:sakanak_app/features/auth/presentation/widgets/header_reset_password.dart';

class OtpResendScreen extends StatefulWidget {
  const OtpResendScreen({super.key, required this.email});
  final String email;
  @override
  State<OtpResendScreen> createState() => _OtpResendScreenState();
}

class _OtpResendScreenState extends State<OtpResendScreen> {
  TextEditingController otpController = TextEditingController();
  GlobalKey<FormState> key = GlobalKey();
  int _seconds = 59;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _seconds = 59;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        timer.cancel();
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = AppColors.primaryColor;
    final emptyBorderColor = AppColors.greyColor;

    final defaultPinTheme = PinTheme(
      width: 50.w,
      height: 50.h,
      textStyle: TextStyle(
        fontSize: 18.sp,
        color: borderColor,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: emptyBorderColor, width: 1.5),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: borderColor, width: 2),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: borderColor, width: 2),
      ),
    );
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
        if (state is SendOtpSucces) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.sendOtpModel.message),
              backgroundColor: AppColors.primaryColor,
            ),
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EnterNewPassword(
                email: widget.email,
                token: state.sendOtpModel.token,
              ),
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
              'رمز OTP',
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
                          'تم إرسال رمز التحقق المكوّن من 6 أرقام إلى بريدك الإلكتروني\n يرجى إدخال الرمز خلال الدقائق القادمة لإتمام عملية التحقق.',
                    ),
                    SizedBox(height: 62.h),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Pinput(
                        controller: otpController,
                        validator: FormValidator.generalValidator,
                        length: 6,
                        defaultPinTheme: defaultPinTheme,
                        focusedPinTheme: focusedPinTheme,
                        submittedPinTheme: submittedPinTheme,
                      ),
                    ),
                    SizedBox(height: 24.h),

                    state is ResetPasswordLoading
                        ? CircularProgressIndicator()
                        : CustomButtonWidget(
                            text: 'تحقق',
                            ontap: () {
                              if (key.currentState!.validate()) {
                                cubit.sendOtp(
                                  email: widget.email,
                                  code: otpController.text,
                                );
                              }
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) => EnterNewPassword(),
                              //   ),
                              // );
                            },
                          ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "00:${_seconds.toString().padLeft(2, '0')}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextButton(
                          onPressed: _seconds == 0 ? _startTimer : null,
                          child: Text(
                            'اعادة ارسال الرمز ',
                            style: TextStyle(
                              color: _seconds == 0
                                  ? AppColors.primaryColor
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ],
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
