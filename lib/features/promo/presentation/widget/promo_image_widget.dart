import 'package:flutter/material.dart';
import 'package:ren_ang/general/assets/img/image_general.dart';
import 'package:ren_ang/general/color.dart';

class PromoImageWidget extends StatelessWidget {
  final String? imageUrl;
  final double width;
  final double height;
  final double borderRadius;
  final IconData fallbackIcon;

  const PromoImageWidget({
    super.key,
    this.imageUrl,
    this.width = 80,
    this.height = 80,
    this.borderRadius = 12,
    this.fallbackIcon = Icons.local_offer_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: ColorPallete.accent.withOpacity(0.2),
        border: Border.all(
          color: ColorPallete.accent.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: imageUrl != null && imageUrl!.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(borderRadius),
              child: Image.asset(
                ImageGeneral.src(imageUrl!),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildFallbackIcon();
                },
              ),
            )
          : _buildFallbackIcon(),
    );
  }

  Widget _buildFallbackIcon() {
    return Icon(
      fallbackIcon,
      size: width * 0.5,
      color: ColorPallete.primary,
    );
  }
}
