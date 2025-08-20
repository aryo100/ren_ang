import 'package:flutter/material.dart';
import 'package:ren_ang/general/color.dart';

class AvailableItemWidget extends StatelessWidget {
  final Function() onTap;
  final String text;
  final bool isSelected;
  const AvailableItemWidget(
      {super.key,
      required this.onTap,
      required this.text,
      required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                color: ColorPallete.background,
                borderRadius: BorderRadius.circular(50))
            : null,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.bold : null,
            color: ColorPallete.primary,
          ),
        ),
      ),
    );
  }
}
