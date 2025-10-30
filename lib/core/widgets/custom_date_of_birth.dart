import 'package:flutter/material.dart';
import 'package:sakanak_app/core/widgets/custom_drop_down.dart';

class CustomDateOfBirth extends StatefulWidget {
  const CustomDateOfBirth({super.key, this.onDateSelected});
  final ValueChanged<String>? onDateSelected; // دالة بيرجع بيها التاريخ المختار

  @override
  State<CustomDateOfBirth> createState() => _CustomDateOfBirthState();
}

class _CustomDateOfBirthState extends State<CustomDateOfBirth> {
  int selectedDay = 24;
  String selectedMonth = 'اغسطس';
  int selectedYear = 2002;

  final List<int> days = List.generate(31, (index) => index + 1);

  final List<String> months = [
    'يناير',
    'فبراير',
    'مارس',
    'ابريل',
    'مايو',
    'يونيو',
    'يوليو',
    'اغسطس',
    'سبتمبر',
    'اكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  final List<int> years = List.generate(
    DateTime.now().year - 1973,
    (index) => 1974 + index,
  );
  int _monthToNumber(String month) {
    return months.indexOf(month) + 1;
  }

  void _notifyParent() {
    // نكوّن التاريخ بصيغة yyyy-MM-dd زي الـAPI
    final formattedDate =
        '${selectedYear.toString().padLeft(4, '0')}-${_monthToNumber(selectedMonth).toString().padLeft(2, '0')}-${selectedDay.toString().padLeft(2, '0')}';

    widget.onDateSelected?.call(formattedDate);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomDropdown<int>(
            label: "اليوم",
            value: selectedDay,
            items: days,
            onChanged: (value) {
              setState(() => selectedDay = value!);
              _notifyParent();
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: CustomDropdown<String>(
            label: "الشهر",
            value: selectedMonth,
            items: months,
            onChanged: (value) {
              setState(() => selectedMonth = value!);
              _notifyParent();
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: CustomDropdown<int>(
            label: "السنة",
            value: selectedYear,
            items: years,
            onChanged: (value) {
              setState(() => selectedYear = value!);
              _notifyParent();
            },
          ),
        ),
      ],
    );
  }
}
