import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:sakanak_app/core/utils/app_images.dart';
import 'package:sakanak_app/core/widgets/custom_social_button.dart';

class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSocialButton(
          image: Image.asset(AppImages.googleIcon),
          text: 'تسجيل الدخول باستخدام جوجل',
          boxBorder: Border.all(color: Colors.grey),
        ),
        const SizedBox(height: 8),
        CustomSocialButton(
          color: Colors.black,
          icon: FontAwesomeIcons.apple,
          iconColor: Colors.white,
          textColor: Colors.white,
          text: 'تسجيل الدخول باستخدام ابل',
          boxBorder: Border.all(color: Colors.grey),
        ),
      ],
    );
  }
}
