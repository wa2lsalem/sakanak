import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';

class CustomButtonWidget extends StatelessWidget {
  const CustomButtonWidget({
    super.key,
    this.ontap,
    required this.text,
    this.color,
    this.textColor,
    this.icon,
    this.boxBorder,
    this.iconColor,
    this.image,
  });
  final String text;
  final VoidCallback? ontap;
  final Color? color;
  final Color? textColor;
  final IconData? icon;
  final BoxBorder? boxBorder;
  final Color? iconColor;
  final Image? image;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        height: 56.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: color ?? AppColors.primaryColor,
          borderRadius: BorderRadius.circular(12),
          border: boxBorder,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: textColor ?? AppColors.whiteColor,
            ),
          ),
        ),
      ),
    );
  }
}

// class CustomButtonWidget extends StatelessWidget {
//   const CustomButtonWidget({
//     super.key,
//     required this.text,
//     this.onPressed,
//     this.color,
//     this.textColor,
//     this.icon,
//     this.iconColor,
//   });

//   final String text;
//   final VoidCallback? onPressed;
//   final Color? color;
//   final Color? textColor;
//   final IconData? icon;
//   final Color? iconColor;

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(

//       onPressed: onPressed,
//       style: ElevatedButton.styleFrom(
//         foregroundColor: color,
//         backgroundColor: color, // لون الخلفية
//         minimumSize: const Size(double.infinity, 60), // طول الزرار
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         elevation: 2, // ظل خفيف
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           if (icon != null) ...[
//             FaIcon(icon, color: iconColor),
//             const SizedBox(width: 8),
//           ],
//           Text(
//             text,
//             style: TextStyle(fontSize: 18, color: textColor ?? Colors.white),
//           ),
//         ],
//       ),
//     );
//   }
// }
