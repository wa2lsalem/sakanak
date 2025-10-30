import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:sakanak_app/core/cache/cache_helper.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/core/widgets/custom_align_widget.dart';
import 'package:sakanak_app/core/widgets/custom_button_widget.dart';

import '../../data/models/offer_request_model.dart';

class WhenTrasnefer extends StatefulWidget {
  const WhenTrasnefer({
    super.key,
    required this.controller,
    required this.holder,
  });
  final PageController controller;
  final OfferRequestModel holder;
  @override
  State<WhenTrasnefer> createState() => _WhenTrasneferState();
}

class _WhenTrasneferState extends State<WhenTrasnefer> {
  DateTime? selectedDate;
  @override
  void initState() {
    super.initState();
    _loadSavedData(); // ✅ أول ما الشاشة تفتح هنجرب نجيب التاريخ المحفوظ
  }

  Future<void> _loadSavedData() async {
    final savedDate = CacheHelper().getData(key: 'selected_date');
    if (savedDate != null) {
      setState(() {
        selectedDate = DateTime.parse(savedDate);
      });
    }
  }

  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2040),
      locale: const Locale('ar', ''),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
      await CacheHelper().saveData(
        key: 'selected_date',
        value: picked.toIso8601String(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 16.h),
            CustomAlign(text: 'طلب نقل سكن'),
            SizedBox(height: 24.h),
            CustomAlign(
              text: 'متي تريد الإنتقال؟',
              textStyle: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 31.h),
            GestureDetector(
              onTap: () => selectDate(),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                height: 48.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedDate == null
                          ? 'اختار يوم الحجز'
                          : DateFormat('dd / MM / yyyy').format(selectedDate!),
                    ),
                    const Icon(Icons.calendar_today),
                  ],
                ),
              ),
            ),
            SizedBox(height: 32.h),
            CustomButtonWidget(
              text: 'التالي',
              textColor: AppColors.blackColor,
              ontap: () {
                if (selectedDate == null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('من فضلك اختار اولا')));
                } else {
                  widget.holder.relocationDate = selectedDate.toString();

                  widget.controller.nextPage(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
