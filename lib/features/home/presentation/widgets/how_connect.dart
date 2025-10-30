import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/utils/validator/form_validator.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/core/widgets/custom_text_form_field.dart';
import 'package:sakanak_app/features/home/data/models/offer_request_model.dart';
import 'package:sakanak_app/features/home/logic/cubit/offer_cubit.dart';
import 'package:sakanak_app/features/home/presentation/views/summary_offer.dart';

class HowConnect extends StatefulWidget {
  final PageController controller;
  final OfferRequestModel holder;
  const HowConnect({super.key, required this.controller, required this.holder});

  @override
  State<HowConnect> createState() => _HowConnectState();
}

class _HowConnectState extends State<HowConnect> {
  final TextEditingController name = TextEditingController();

  final TextEditingController email = TextEditingController();

  final TextEditingController phone = TextEditingController();

  GlobalKey<FormState> connectKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: BlocConsumer<OfferCubit, OfferState>(
          listener: (context, state) {
            if (state is OfferFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.err),
                  backgroundColor: AppColors.redColor,
                ),
              );
              log(state.err);
            }
            if (state is OfferSucces) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.offerModel.message),
                  backgroundColor: AppColors.primaryColor,
                ),
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SummaryOfferScreen(data: widget.holder),
                ),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<OfferCubit>();
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Form(
                key: connectKey,
                child: Column(
                  children: [
                    SizedBox(height: 16.h),
                    CustomAlign(text: 'طلب نقل سكن'),
                    SizedBox(height: 24.h),
                    CustomAlign(
                      text: 'كيف يمكن لشركات النقل التواصل معك؟',
                      textStyle: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    CustomAlign(text: 'بريدك الالكتروني'),
                    SizedBox(height: 16.h),
                    CustomTextFormField(
                      hintText: 'ادخل بريدك الالكتروني   ',
                      validator: FormValidator.emailValidator,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: email,
                      suffixIcon: const Icon(Icons.email_outlined),
                    ),
                    SizedBox(height: 24.h),

                    CustomAlign(text: 'الاسم'),
                    SizedBox(height: 16.h),

                    CustomTextFormField(
                      hintText: 'الاسم ثلاثي',
                      validator: FormValidator.generalValidator,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: name,
                      suffixIcon: const Icon(Icons.person),
                    ),
                    SizedBox(height: 24.h),
                    CustomAlign(text: 'رقم الهاتف'),

                    SizedBox(height: 16.h),
                    CustomTextFormField(
                      controller: phone,
                      validator: FormValidator.numberValidator,
                      keyboardType: TextInputType.number,
                      suffixIcon: Icon(Icons.phone_outlined),
                    ),
                    SizedBox(height: 32.h),
                    CustomButtonWidget(
                      text: 'قارن العروض',
                      textColor: AppColors.blackColor,
                      ontap: () {
                        if (connectKey.currentState!.validate()) {
                          widget.holder.email = email.text;
                          widget.holder.phone = phone.text;
                          widget.holder.name = name.text;

                          cubit.relocation(model: widget.holder);
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
