import 'package:flutter/material.dart';

class CustomRadioButton extends StatefulWidget {
  const CustomRadioButton({super.key, this.onGenderSelected});
  final ValueChanged<String>? onGenderSelected;

  @override
  State<CustomRadioButton> createState() => _CustomRadioButtonState();
}

class _CustomRadioButtonState extends State<CustomRadioButton> {
  String selectedGender = 'ذكر';

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max, // ياخد كل العرض
      mainAxisAlignment: MainAxisAlignment.start, // يثبت العناصر على الشمال
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio<String>(
              value: 'ذكر',
              groupValue: selectedGender,
              onChanged: (value) {
                setState(() => selectedGender = value!);
                widget.onGenderSelected?.call(value!); // نرجع القيمة
              },
            ),
            const Text('ذكر'),
          ],
        ),
        const SizedBox(width: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio<String>(
              value: 'انثى',
              groupValue: selectedGender,
              onChanged: (value) {
                setState(() => selectedGender = value!);
                widget.onGenderSelected?.call(value!);
              },
            ),
            const Text('انثى'),
          ],
        ),
      ],
    );
  }
}
