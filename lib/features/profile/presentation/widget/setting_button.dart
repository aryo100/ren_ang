import 'package:flutter/material.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/size.dart';

class SettingButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Function() onTap;
  const SettingButton({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size.width,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(icon, size: 32, color: ColorPallete.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: ColorPallete.primary)),
                    Text(subtitle,
                        style: const TextStyle(
                            fontSize: 16, color: ColorPallete.primary)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
