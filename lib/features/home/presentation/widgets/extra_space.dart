import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/features/home/data/models/offer_request_model.dart';
import 'package:sakanak_app/features/home/presentation/components/circular_button.dart';

class ExtraSpace extends StatefulWidget {
  const ExtraSpace({super.key, required this.controller, required this.holder});
  final PageController controller;
  final OfferRequestModel holder;
  @override
  State<ExtraSpace> createState() => _ExtraSpaceState();
}

class _ExtraSpaceState extends State<ExtraSpace> {
  bool isBalcony = false;
  bool isRooftop = false;
  bool isBasement = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          SizedBox(height: 16.h),
          CustomAlign(text: 'طلب نقل سكن'),
          SizedBox(height: 24.h),
          CustomAlign(
            text: 'هل يوجد مساحة إضافية',
            textStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 24.h),
          Align(
            alignment: Alignment.centerRight,
            child: Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: [
                CircularButton(
                  title: 'بلكونة',
                  onTap: () {
                    setState(() {
                      isBalcony = !isBalcony;
                    });
                  },
                  isSelected: isBalcony,
                  width: 143.w,
                ),
                CircularButton(
                  title: 'سطح',
                  onTap: () {
                    setState(() {
                      isRooftop = !isRooftop;
                    });
                  },
                  isSelected: isRooftop,
                  width: 113.w,
                ),
                CircularButton(
                  title: 'قبو',
                  onTap: () {
                    setState(() {
                      isBasement = !isBasement;
                    });
                  },
                  isSelected: isBasement,
                  width: 113.w,
                ),
              ],
            ),
          ),
          SizedBox(height: 53.h),
          CustomButtonWidget(
            text: 'التالي',
            textColor: AppColors.blackColor,
            ontap: () {
              widget.holder.hasBalcony = isBalcony;
              widget.holder.hasBasement = isBasement;
              widget.holder.hasRooftop = isRooftop;

              widget.controller.nextPage(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              );
            },
          ),
        ],
      ),
    );
  }
}
