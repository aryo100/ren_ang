import 'package:flutter/material.dart';
import 'package:ren_ang/features/booking/presentation/detail_booking/widget/label_booking_widget.dart';

class DetailBookingScreen extends StatelessWidget {
  const DetailBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 32,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Detail Booking',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('Payment will do manually. status payment will soon update',
                style: TextStyle(fontSize: 16, color: Colors.grey)),
            SizedBox(height: 24),
            LabelBooking(label: 'Date & Time', value: '12 Juni 2025, 08:00'),
            LabelBooking(label: 'Status Pesanan', value: 'Menunggu konfirmasi'),
            LabelBooking(label: 'Note', value: ''),
            Text('Lumayan jvj gjhghgjhg hjg h gjhg h  hgjh gjh gjhg jhg jh ghjgjhg jhg'),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
