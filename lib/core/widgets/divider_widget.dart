import 'package:flutter/material.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: Divider(color: Colors.grey, thickness: 1, endIndent: 10),
        ),
        Text(
          "او",
          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
        ),
        Expanded(child: Divider(color: Colors.grey, thickness: 1, indent: 10)),
      ],
    );
  }
}
