import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/utils/validator/form_validator.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/core/widgets/custom_text_form_field.dart';
import 'package:sakanak_app/features/home/data/models/offer_request_model.dart';

class ResidenceForm extends StatefulWidget {
  final PageController controller;
  final OfferRequestModel holder;
  const ResidenceForm({
    super.key,
    required this.controller,
    required this.holder,
  });

  @override
  State<ResidenceForm> createState() => _ResidenceFormState();
}

class _ResidenceFormState extends State<ResidenceForm> {
  final TextEditingController currentLocation = TextEditingController();
  final TextEditingController space = TextEditingController();
  final TextEditingController newLocation = TextEditingController();
  GlobalKey<FormState> locationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: locationKey,
      child: Column(
        children: [
          CustomAlign(text: 'مكان الاقامة الحالي'),
          SizedBox(height: 8.h),

          CustomTextFormField(
            hintText: 'الشارع،المدينة،الرقم البريدي',
            controller: currentLocation,
            validator: FormValidator.generalValidator,
          ),
          SizedBox(height: 16.h),

          CustomAlign(text: 'المساحة'),
          SizedBox(height: 8.h),
          CustomTextFormField(
            hintText:
                '                                                                                     م2',

            controller: space,
            keyboardType: TextInputType.number,
            validator: FormValidator.generalValidator,
          ),
          SizedBox(height: 16.h),
          CustomAlign(text: 'مكان الاقامة الجديد'),
          SizedBox(height: 8.h),
          CustomTextFormField(
            hintText: 'الشارع،المدينة،الرقم البريدي',
            controller: newLocation,
            validator: FormValidator.generalValidator,
          ),
          SizedBox(height: 32.h),
          CustomButtonWidget(
            text: 'قارن العروض مجانا',
            textColor: AppColors.blackColor,
            ontap: () {
              if (locationKey.currentState!.validate()) {
                widget.holder.currentLocation = currentLocation.text;
                widget.holder.space = space.text;
                widget.holder.newLocation = newLocation.text;

                log(widget.holder.currentLocation!);
                widget.controller.nextPage(
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
