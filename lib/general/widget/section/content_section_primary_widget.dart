import 'package:flutter/material.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/size.dart';

class ContentSectionPrimaryWidget extends StatelessWidget {
  final Widget content;
  final Widget action;
  final Function() onTapAction;

  const ContentSectionPrimaryWidget({
    super.key,
    required this.content,
    required this.action,
    required this.onTapAction,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapAction,
      child: Container(
        width: size.width,
        decoration: const BoxDecoration(color: ColorPallete.background),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: content,
              ),
              action,
            ],
          ),
        ),
      ),
    );
  }
}
