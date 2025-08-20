import 'package:flutter/material.dart';
import 'package:ren_ang/general/color.dart';

class IconPrimary extends StatelessWidget {
  final IconData icon;
  final String title;

  const IconPrimary({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
            decoration: BoxDecoration(
              color: ColorPallete.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(12),
            child: Icon(
              icon,
              size: 28,
              color: Colors.white,
            )),
        const SizedBox(height: 10),
        Text(title,
            style: const TextStyle(
              fontSize: 18,
              color: ColorPallete.primary,
              fontWeight: FontWeight.bold,
            )),
      ],
    );
  }
}
