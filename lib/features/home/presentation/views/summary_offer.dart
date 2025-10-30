import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:sakanak_app/features/home/data/models/offer_request_model.dart';

class SummaryOfferScreen extends StatelessWidget {
  final OfferRequestModel data;

  const SummaryOfferScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ملخص الطلب'), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('مكان الإقامة الحالي: ${data.currentLocation}'),
              SizedBox(height: 8.h),
              Text('المساحة: ${data.space}'),
              SizedBox(height: 8.h),
              Text('مكان الإقامة الجديد: ${data.newLocation}'),
              SizedBox(height: 8.h),
              Text('نوع السكن الحالي: ${data.currentHousingType}'),
              SizedBox(height: 8.h),
              Text('نوع السكن الجديد: ${data.newHousingType}'),
              SizedBox(height: 8.h),
              Text('بلكونة: ${data.hasBalcony}'),
              Text('سطح: ${data.hasRooftop}'),
              Text('قبو: ${data.hasBasement}'),
              SizedBox(height: 8.h),
              Text('عدد الأشخاص: ${data.peopleCount}'),
              Text('الدفع بواسطة: ${data.relocationPaidBy}'),
              Text(
                'تاريخ النقل: ${DateFormat('yyyy-MM-dd').format(DateTime.parse(data.relocationDate!))}',
              ),
              SizedBox(height: 8.h),
              Text('البريد الإلكتروني: ${data.email}'),
              Text('الاسم: ${data.name}'),
              Text('رقم الهاتف: ${data.phone}'),
            ],
          ),
        ),
      ),
    );
  }
}
