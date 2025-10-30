import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';
import 'package:sakanak_app/features/home/presentation/components/selected_button.dart';

import '../../data/models/offer_request_model.dart';

class HowManyPerson extends StatefulWidget {
  const HowManyPerson({
    super.key,
    required this.controller,
    required this.holder,
  });
  final PageController controller;
  final OfferRequestModel holder;

  @override
  State<HowManyPerson> createState() => _HowManyPersonState();
}

class _HowManyPersonState extends State<HowManyPerson> {
  final List<String> options = ['1', '2', '3', '+4'];
  final List<String> person = ['1', '2', '3', '4_plus'];
  int selectedindex = -1;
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
            text: 'اقتربنا من الانتهاء، فقط بضعة\n أسئلة أخرى',
            textStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 31.h),
          CustomAlign(
            text: 'كم عدد الأشخاص المنتقلين؟',
            textStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8.h),
          ...List.generate(options.length, (index) {
            return selectedButton(
              title: options[index],
              onTap: () {
                setState(() {
                  selectedindex = index;
                });
              },
              isSelected: selectedindex == index,
            );
          }),
          SizedBox(height: 53.h),
          CustomButtonWidget(
            text: 'التالي',
            textColor: AppColors.blackColor,
            ontap: () {
              if (selectedindex < 0) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('من فضلك اختار اولا')));
              } else {
                widget.holder.peopleCount = person[selectedindex];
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
