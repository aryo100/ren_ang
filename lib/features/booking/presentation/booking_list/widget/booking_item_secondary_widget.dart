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
  BookingStatus.upcomming: Icons.event_repeat,
  BookingStatus.canceled: Icons.event_busy,
  BookingStatus.done: Icons.event_available,
};

final Map<BookingStatus, Color> bookingStatusColor = {
  BookingStatus.upcomming: ColorPallete.secondary,
  BookingStatus.canceled: Colors.red,
  BookingStatus.done: Colors.green,
};

class BookingItemSecondaryWidget extends StatelessWidget {
  final String date;
  final String time;
  final BookingStatus status;
  const BookingItemSecondaryWidget(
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
            Container(
                decoration: BoxDecoration(
                  color: bookingStatusColor[status],
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(12),
                child: Icon(
                  bookingStatusIcon[status],
                  size: 42,
                  color: Colors.white,
                )),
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
                      style:
                          const TextStyle(fontSize: 16, color: ColorPallete.primary)),
                  Text(time,
                      style:
                          const TextStyle(fontSize: 16, color: ColorPallete.primary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
