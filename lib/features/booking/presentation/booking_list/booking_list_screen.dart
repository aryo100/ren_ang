import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/features/booking/presentation/booking_list/utils/constants.dart';
import 'package:ren_ang/features/booking/presentation/booking_list/widget/booking_item_widget.dart';
import 'package:ren_ang/features/booking/presentation/booking_list/widget/booking_item_secondary_widget.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/widget/section/content_section_primary_widget.dart';
import 'package:ren_ang/general/widget/section/section_primary_widget.dart';
import 'package:ren_ang/general/widget/section/section_secondary_widget.dart';
import 'package:ren_ang/router/path.dart';

class BookingListScreen extends StatelessWidget {
  const BookingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SectionPrimaryWidget(title: 'Booking'),
          ContentSectionPrimaryWidget(
            content: const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Start Booking Here',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: ColorPallete.primary)),
                  SizedBox(height: 4),
                  Text(
                    'fill up date just in second, and payment with virtual',
                    style: TextStyle(
                      fontSize: 16,
                      color: ColorPallete.primary,
                    ),
                  ),
                ],
              ),
            ),
            action: const Icon(Icons.add_circle,
                size: 42, color: ColorPallete.primary),
            onTapAction: () {
              context.push(Paths.addBooking);
            },
          ),
          const SectionSecondaryWidget(
            icon: Icons.check_circle,
            title: 'Done Booking List',
            childrens: [
              BookingItemWidget(
                  date: 'Mon, 25 Maret 2025',
                  time: '08:00 AM',
                  status: BookingStatus.upcomming),
              BookingItemWidget(
                  date: 'Mon, 25 Maret 2025',
                  time: '08:00 AM',
                  status: BookingStatus.canceled),
              BookingItemWidget(
                  date: 'Mon, 25 Maret 2025',
                  time: '08:00 AM',
                  status: BookingStatus.done),
              BookingItemSecondaryWidget(
                  date: 'Mon, 25 Maret 2025',
                  time: '08:00 AM',
                  status: BookingStatus.upcomming),
              BookingItemSecondaryWidget(
                  date: 'Mon, 25 Maret 2025',
                  time: '08:00 AM',
                  status: BookingStatus.canceled),
              BookingItemSecondaryWidget(
                  date: 'Mon, 25 Maret 2025',
                  time: '08:00 AM',
                  status: BookingStatus.done),
            ],
          ),
        ],
      ),
    );
  }
}
