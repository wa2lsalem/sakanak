import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_images.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/features/home/data/models/offer_request_model.dart';
import 'package:sakanak_app/features/home/presentation/widgets/residence_form.dart';

class ResidenceScreen extends StatelessWidget {
  final PageController controller;
  final OfferRequestModel holder;

  const ResidenceScreen({
    super.key,
    required this.controller,
    required this.holder,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: 18.h),
            Image.asset(AppImages.photo),
            SizedBox(height: 40.h),
            CustomAlign(
              text: 'قارن العروض الحالية ووفر إلي ما\n يصل 43%',
              textStyle: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 18.h),
            ResidenceForm(controller: controller, holder: holder),
          ],
        ),
      ),
    );
  }
}
