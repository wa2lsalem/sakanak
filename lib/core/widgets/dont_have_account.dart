import 'package:flutter/material.dart';
import 'package:sakanak_app/core/utils/app_colors.dart';

import '../../features/auth/presentation/signup_screen.dart';

class DontHaveAccountWidget extends StatelessWidget {
  const DontHaveAccountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('ليس لديك حساب؟'),
        TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.all(0),
            minimumSize: Size(0, 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignupScreen()),
            );
          },
          child: Text("انشاء", style: TextStyle(color: AppColors.primaryColor)),
        ),
      ],
    );
  }
}
