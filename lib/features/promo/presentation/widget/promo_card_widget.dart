import 'package:flutter/material.dart';
import 'package:ren_ang/features/promo/domain/models/promo_model.dart';
import 'package:ren_ang/features/promo/presentation/widget/promo_image_widget.dart';
import 'package:ren_ang/general/color.dart';

class PromoCardWidget extends StatelessWidget {
  final PromoModel promo;
  final VoidCallback? onTap;
  final bool isCompact;

  const PromoCardWidget({
    super.key,
    required this.promo,
    this.onTap,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(isCompact ? 12 : 16),
            child: Row(
              children: [
                // Promo Image
                PromoImageWidget(
                  imageUrl: promo.imageUrl,
                  width: isCompact ? 50 : 60,
                  height: isCompact ? 50 : 60,
                  borderRadius: 12,
                ),
                SizedBox(width: isCompact ? 12 : 16),
                
                // Promo Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              promo.title,
                              style: TextStyle(
                                fontSize: isCompact ? 14 : 16,
                                fontWeight: FontWeight.bold,
                                color: ColorPallete.primary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isCompact ? 6 : 8,
                              vertical: isCompact ? 3 : 4,
                            ),
                            decoration: BoxDecoration(
                              color: ColorPallete.secondary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${promo.discountPercentage.toInt()}%',
                              style: TextStyle(
                                fontSize: isCompact ? 10 : 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: isCompact ? 2 : 4),
                      Text(
                        promo.description,
                        style: TextStyle(
                          fontSize: isCompact ? 11 : 12,
                          color: Colors.grey,
                        ),
                        maxLines: isCompact ? 1 : 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: isCompact ? 6 : 8),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: isCompact ? 12 : 14,
                            color: ColorPallete.secondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Berlaku: ${promo.validUntil}',
                            style: TextStyle(
                              fontSize: isCompact ? 10 : 11,
                              color: ColorPallete.secondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Arrow Icon
                Icon(
                  Icons.arrow_forward_ios,
                  size: isCompact ? 14 : 16,
                  color: ColorPallete.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
