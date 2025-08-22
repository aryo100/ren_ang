import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/features/promo/data/datasources/promo_dummy_data.dart';
import 'package:ren_ang/features/promo/domain/models/promo_model.dart';
import 'package:ren_ang/features/promo/presentation/widget/promo_item_widget.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/widget/section/content_section_primary_widget.dart';
import 'package:ren_ang/general/widget/section/section_primary_widget.dart';
import 'package:ren_ang/general/widget/section/section_secondary_widget.dart';
import 'package:ren_ang/router/path.dart';

class PromoListScreen extends StatelessWidget {
  const PromoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PromoModel> promos = PromoDummyData.getPromos();

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header Section
          const SectionPrimaryWidget(title: 'Promo & Discount'),
          ContentSectionPrimaryWidget(
            content: const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Row(
                children: [
                  Icon(Icons.local_offer_rounded,
                      size: 56, color: ColorPallete.primary),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Get Special Discount!',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: ColorPallete.primary)),
                        SizedBox(height: 4),
                        Text(
                          'Choose the promo that suits your needs',
                          style: TextStyle(
                            fontSize: 16,
                            color: ColorPallete.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            action: const SizedBox(),
            onTapAction: () {},
          ),
          // Promo List Section
          SectionSecondaryWidget(
            icon: Icons.celebration,
            title: 'Active Promo',
            childrens: [
              ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: promos.length,
                itemBuilder: (context, index) {
                  final promo = promos[index];
                  return PromoItemWidget(
                    promo: promo,
                    onTap: () {
                      context.push(Paths.promoDetail, extra: {
                        'id': promo.id,
                      });
                    },
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
