import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakanak_app/core/cache/cache_helper.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/utils/validator/form_validator.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/core/widgets/custom_date_of_birth.dart';
import 'package:sakanak_app/core/widgets/custom_radio_button.dart';
import 'package:sakanak_app/core/widgets/custom_text_form_field.dart';
import 'package:sakanak_app/features/auth/data/models/register_request_model.dart';
import 'package:sakanak_app/features/auth/logic/cubit_register/register_cubit.dart';
import 'package:sakanak_app/features/home/presentation/views/home_screen.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  bool isPasswordHidden = false;
  bool isConfirmPasswordHidden = false;
  final TextEditingController firstName = TextEditingController();
  final TextEditingController secondName = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController dateOfBirth = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController gender = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  GlobalKey<FormState> registerKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              backgroundColor: AppColors.redColor,
            ),
          );
        }
        if (state is RegisterSuccess) {
          CacheHelper().saveData(key: 'token', value: state.model.data!);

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
        final cubit = context.read<RegisterCubit>();

        return Form(
          key: registerKey,
          child: Column(
            children: [
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        CustomAlign(text: 'الاسم الاول'),
                        CustomTextFormField(
                          validator: FormValidator.generalValidator,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          hintText: 'الاسم الاول',
                          controller: firstName,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      children: [
                        CustomAlign(text: 'الاسم التاني'),
                        CustomTextFormField(
                          hintText: 'الاسم التاني',
                          validator: FormValidator.generalValidator,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          controller: secondName,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              CustomAlign(text: 'بريدك الالكتروني'),
              CustomTextFormField(
                hintText: 'ادخل بريدك الالكتروني   ',
                validator: FormValidator.emailValidator,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: email,
              ),
              const SizedBox(height: 12),
              CustomAlign(text: 'تاريخ الميلاد'),
              const SizedBox(height: 12),
              CustomDateOfBirth(
                onDateSelected: (value) {
                  dateOfBirth.text = value;
                },
              ),
              const SizedBox(height: 12),

              CustomAlign(text: 'رقم الهاتف'),
              CustomTextFormField(
                validator: FormValidator.numberValidator,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                hintText: 'ادخل رقم الهاتف',
                controller: phone,
              ),
              const SizedBox(height: 12),
              CustomAlign(text: 'اختار النوع'),
              CustomRadioButton(
                onGenderSelected: (value) {
                  gender.text = value == 'ذكر' ? 'male' : 'female';
                },
              ),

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
              const SizedBox(height: 16),
              state is RegisterLoading
                  ? CircularProgressIndicator()
                  : CustomButtonWidget(
                      text: 'انشاء',
                      color: AppColors.primaryColor,
                      textColor: Colors.white,
                      ontap: () {
                        _checkValidationThenRegister(cubit);
                      },
                    ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _checkValidationThenRegister(RegisterCubit cubit) {
    if (registerKey.currentState!.validate()) {
      cubit.registerUser(
        modell: RegisterRequestModel(
          name: firstName.text,
          secondName: secondName.text,
          email: email.text,
          password: password.text,
          confirmPassword: confirmPassword.text,
          phone: phone.text,
          gender: gender.text.isEmpty ? 'male' : gender.text,
          dateOfBirth: dateOfBirth.text,
        ),
      );
    }
  }
}
