import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/features/promo/data/datasources/promo_dummy_data.dart';
import 'package:ren_ang/features/promo/domain/models/promo_model.dart';
import 'package:ren_ang/features/promo/presentation/widget/promo_item_widget.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/widget/section/content_section_primary_widget.dart';
import 'package:ren_ang/general/widget/section/section_secondary_widget.dart';
import 'package:ren_ang/router/path.dart';

class PromoSectionWidget extends StatelessWidget {
  const PromoSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PromoModel> featuredPromos =
        PromoDummyData.getPromos().take(3).toList();

    return SectionSecondaryWidget(
      icon: Icons.local_offer_rounded,
      title: 'Promo & Discount',
      childrens: [
        ContentSectionPrimaryWidget(
          content: const Text(
            'New Promo',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ColorPallete.primary,
            ),
          ),
          action: const Row(
            children: [
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 14,
                  color: ColorPallete.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: ColorPallete.primary,
              ),
            ],
          ),
          onTapAction: () {},
        ),
        const SizedBox(height: 16),
        Column(
          children: featuredPromos
              .map((promo) => PromoItemWidget(
                    promo: promo,
                    onTap: () {
                      context.push(Paths.promoDetail, extra: {
                        'id': promo.id,
                      });
                    },
                  ))
              .toList(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
