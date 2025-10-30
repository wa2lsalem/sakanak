import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/features/home/presentation/components/selected_button.dart';

import '../../data/models/offer_request_model.dart';

class WhoCost extends StatefulWidget {
  const WhoCost({super.key, required this.controller, required this.holder});
  final PageController controller;
  final OfferRequestModel holder;
  @override
  State<WhoCost> createState() => _WhoCostState();
}

class _WhoCostState extends State<WhoCost> {
  int selectedIndex = -1;
  final List<String> options = ['أنا', 'جهة حكومية', 'صاحب العمل'];
  final List<String> cost = ['self', 'government', 'employer'];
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
            text: 'من يتحمل تكاليف الإنتقال؟',
            textStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 31.h),
          ...List.generate(options.length, (index) {
            return selectedButton(
              title: options[index],
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              isSelected: selectedIndex == index,
            );
          }),
          SizedBox(height: 32.h),
          CustomButtonWidget(
            text: 'التالي',
            textColor: AppColors.blackColor,
            ontap: () {
              if (selectedIndex < 0) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('من فضلك اختار اولا')));
              } else {
                widget.holder.relocationPaidBy = cost[selectedIndex];
                widget.controller.nextPage(
                  duration: Duration(milliseconds: 500),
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
