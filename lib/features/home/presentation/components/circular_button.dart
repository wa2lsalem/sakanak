import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';

class CircularButton extends StatelessWidget {
  const CircularButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.isSelected,
    required this.width,
  });
  final String title;
  final bool isSelected;
  final double width;

  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 48.h,
            width: width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32.sp),
              border: Border.all(
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.greyColor,
              ),
            ),
            child: Center(
              child: Text(
                title,
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
