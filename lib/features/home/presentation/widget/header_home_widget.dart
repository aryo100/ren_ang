import 'package:flutter/material.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/size.dart';

class HeaderHomeWidget extends StatelessWidget {
  final Widget logo;
  final Widget headline;

  const HeaderHomeWidget({
    super.key,
    required this.logo,
    required this.headline,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height * 0.078,
      width: size.width,
      alignment: Alignment.bottomCenter,
      decoration: BoxDecoration(
        color: ColorPallete.primary,
        border: Border.all(width: 0, color: Colors.white),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36).copyWith(top: 53),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            logo,
            const SizedBox(height: 24),
            headline,
          ],
        ),
      ),
    );
  }
}
