import 'package:flutter/material.dart';
import 'package:ren_ang/features/booking/presentation/booking_list/utils/constants.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/size.dart';

final Map<BookingStatus, String> bookingStatusLabel = {
  BookingStatus.upcomming: 'Upcomming',
  BookingStatus.canceled: 'Canceled',
  BookingStatus.done: 'Done',
};

final Map<BookingStatus, IconData> bookingStatusIcon = {
  BookingStatus.upcomming: Icons.error,
  BookingStatus.canceled: Icons.cancel,
  BookingStatus.done: Icons.check_circle,
};

final Map<BookingStatus, Color> bookingStatusColor = {
  BookingStatus.upcomming: ColorPallete.secondary,
  BookingStatus.canceled: Colors.red,
  BookingStatus.done: Colors.green,
};

class BookingItemWidget extends StatelessWidget {
  final String date;
  final String time;
  final BookingStatus status;
  const BookingItemWidget(
      {super.key,
      required this.date,
      required this.time,
      required this.status});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomRight,
              children: [
                Container(
                    decoration: BoxDecoration(
                      color: ColorPallete.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(
                      Icons.calendar_today,
                      size: 42,
                      color: Colors.white,
                    )),
                Positioned(
                  right: -10,
                  bottom: -10,
                  child: Stack(
                    children: [
                      Icon(
                        bookingStatusIcon[status],
                        size: 28,
                        color: Colors.white,
                      ),
                      Icon(
                        Icons.error,
                        size: 28,
                        color: bookingStatusColor[status],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bookingStatusLabel[status] ?? "",
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: ColorPallete.primary)),
                  Text(date,
                      style: const TextStyle(
                          fontSize: 16, color: ColorPallete.primary)),
                  Text(time,
                      style: const TextStyle(
                          fontSize: 16, color: ColorPallete.primary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
