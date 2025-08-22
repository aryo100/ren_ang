import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:ren_ang/general/widget/section/content_section_primary_widget.dart';
import 'package:ren_ang/features/home/presentation/widget/icon_primary.dart';
import 'package:ren_ang/general/widget/section/section_secondary_widget.dart';
import 'package:ren_ang/general/assets/img/image_general.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/features/promo/presentation/widget/promo_section_widget.dart';

import 'widget/header_home_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const HeaderHomeWidget(
            logo: Center(
              child: Text('Ren-ang',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
            headline: Text('Book swimming pool in just a minute?',
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ),
          SectionSecondaryWidget(
            icon: Icons.image,
            title: 'Our Facilities',
            childrens: [
              Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                child: CarouselSlider(
                  items: [
                    Container(
                      margin: const EdgeInsets.only(right: 10),
                      child: ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10.0)),
                        child: Image.asset(
                          ImageGeneral.src("img/swim.jpg"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                  options: CarouselOptions(
                    viewportFraction: 1.0,
                    enlargeCenterPage: false,
                    disableCenter: true,
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 32),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconPrimary(icon: Icons.ac_unit, title: 'AC'),
                        SizedBox(width: 20),
                        IconPrimary(icon: Icons.wifi, title: 'Wifi'),
                        SizedBox(width: 20),
                        IconPrimary(icon: Icons.wc, title: 'WC'),
                        SizedBox(width: 20),
                        IconPrimary(icon: Icons.restaurant_menu, title: 'Menu'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SectionSecondaryWidget(
            icon: Icons.location_on,
            title: 'Location',
            childrens: [
              ContentSectionPrimaryWidget(
                content: const Text(
                    'Jl. Pondok Vabe 5 No. 9, Pamulang, Tangerang Selatan, Banten',
                    style:                                
                        TextStyle(fontSize: 16, color: ColorPallete.primary)),
                action: const Icon(Icons.search_rounded,
                    size: 36, color: ColorPallete.primary),
                onTapAction: () {},
              ),
            ],
          ),
          
          // Promo Section
          const PromoSectionWidget(),
        ],
      ),
    );
  } 
}
