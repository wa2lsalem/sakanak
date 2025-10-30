import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/features/home/presentation/components/selected_button.dart';

import '../../data/models/offer_request_model.dart';

class WhereLive extends StatefulWidget {
  const WhereLive({super.key, required this.controller, required this.holder});
  final PageController controller;
  final OfferRequestModel holder;
  @override
  State<WhereLive> createState() => _WhereLiveState();
}

class _WhereLiveState extends State<WhereLive> {
  int selectedIndex = -1;
  final List<String> options = [
    'غرفة',
    'شقه (1-2 غرفة)',
    'شقه (+3 غرفة)',
    'منزل',
  ];
  final List<String> room = [
    'room',
    'apartment_1_2',
    'apartment_3_plus',
    'house',
  ];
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
            text: 'أين تعيش الآن؟',
            textStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8.h),

          ...List.generate(options.length, (index) {
            return selectedButton(
              title: options[index],
              isSelected: selectedIndex == index,

              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
            );
          }),
          SizedBox(height: 40.h),
          CustomButtonWidget(
            text: 'التالي',
            textColor: AppColors.blackColor,
            ontap: () {
              if (selectedIndex < 0) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('من فضلك اختار اولا')));
              } else {
                widget.holder.currentHousingType = room[selectedIndex];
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
