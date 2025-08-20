import 'package:flutter/material.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/size.dart';

class SectionSecondaryWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget>? childrens;

  const SectionSecondaryWidget({
    super.key,
    required this.icon,
    required this.title,
    this.childrens,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Container(
            width: size.width,
            decoration: const BoxDecoration(color: ColorPallete.accent),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Row(
                children: [
                  Icon(icon, size: 24, color: Colors.white),
                  const SizedBox(width: 4),
                  Text(title,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ],
              ),
            ),
          ),
          ...(childrens ?? []),
        ],
      ),
    );
  }
}
