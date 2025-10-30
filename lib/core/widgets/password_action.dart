import 'package:flutter/material.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';
import 'package:sakanak_app/features/auth/presentation/reset_password_screen.dart';

class PasswordAction extends StatefulWidget {
  const PasswordAction({super.key, required this.onRememberChanged});
  final Function(bool) onRememberChanged;
  @override
  State<PasswordAction> createState() => _PasswordActionState();
}

class _PasswordActionState extends State<PasswordAction> {
  bool isRememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ResetPasswordScreen()),
            );
          },
          child: Text(
            "هل نسيت كلمه المرور؟",
            style: TextStyle(color: AppColors.primaryColor),
          ),
        ),
        Row(
          children: [
            Checkbox(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(4),
              ),
              fillColor: WidgetStateProperty.all(Colors.transparent),
              checkColor: AppColors.primaryColor,
              side: WidgetStateBorderSide.resolveWith(
                (states) => BorderSide(color: AppColors.primaryColor, width: 2),
              ),
              value: isRememberMe,
              onChanged: (value) {
                setState(() {
                  isRememberMe = value!;
                });
                widget.onRememberChanged(isRememberMe);
              },
              materialTapTargetSize:
                  MaterialTapTargetSize.shrinkWrap, // يشيل المسافات الزيادة
              visualDensity: VisualDensity.compact, // يخليها مضغوطة أكتر
            ),
            Text("تذكرني"),
          ],
        ),
      ],
    );
  }
}
