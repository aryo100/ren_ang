import 'package:flutter/material.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/size.dart';

class SectionPrimaryWidget extends StatelessWidget {
  final String title;
  final List<Widget>? childrens;
  const SectionPrimaryWidget({super.key, required this.title, this.childrens});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: size.width,
          margin: const EdgeInsets.only(top: 53),
          decoration: const BoxDecoration(color: ColorPallete.primary),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(title,
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ),
        ),
        ...(childrens ?? []),
      ],
    );
  }
}
