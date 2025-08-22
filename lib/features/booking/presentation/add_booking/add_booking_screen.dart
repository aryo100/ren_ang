import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/features/booking/presentation/add_booking/widget/available_item_widget.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/widget/input/input_textarea_field.dart';
import 'package:ren_ang/router/path.dart';
import 'package:table_calendar/table_calendar.dart';

class AddBookingScreen extends StatefulWidget {
  const AddBookingScreen({super.key});

  @override
  State<AddBookingScreen> createState() => _AddBookingScreenState();
}

class _AddBookingScreenState extends State<AddBookingScreen> {
  late DateTime currentDate = DateTime.now();
  late GlobalKey calendarKey = GlobalKey();
  late List<num> availableTime = [8, 11, 14, 17];
  late num selectedTime = -1;

  @override
  void initState() {
    super.initState();
    currentDate = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 32,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Create Booking',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('choose the best fit available date and time',
                      style: TextStyle(fontSize: 16, color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 24),
              TableCalendar(
                key: calendarKey,
                focusedDay: currentDate,
                currentDay: currentDate,
                firstDay: DateTime.now(),
                lastDay: DateTime.now().add(const Duration(days: 360)),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    currentDate = selectedDay;
                  });
                },
                weekNumbersVisible: false,
                sixWeekMonthsEnforced: false,
                availableCalendarFormats: const {
                  CalendarFormat.month: 'Month',
                },
                calendarStyle: const CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Colors.black12,
                    shape: BoxShape.circle,
                  ),
                  todayTextStyle: TextStyle(fontWeight: FontWeight.bold),
                  selectedDecoration: BoxDecoration(
                    color: ColorPallete.primary,
                    shape: BoxShape.circle,
                  ),
                  selectedTextStyle: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  weekendTextStyle: TextStyle(color: Colors.red),
                ),
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
              ),
              const SizedBox(
                height: 42,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      const Text(
                        'Morning',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          // color: ColorPallete.accent,
                        ),
                      ),
                      ...(availableTime
                          .where((time) => time <= 12)
                          .map((time) => AvailableItemWidget(
                                isSelected: selectedTime == time,
                                onTap: () {
                                  setState(() {
                                    selectedTime = time;
                                  });
                                },
                                text: "$time:00",
                              ))
                          .toList()),
                    ],
                  ),
                  Column(
                    children: [
                      const Text(
                        'Afternoon',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          // color: ColorPallete.accent,
                        ),
                      ),
                      ...(availableTime
                          .where((time) => time > 12)
                          .map((time) => AvailableItemWidget(
                                isSelected: selectedTime == time,
                                onTap: () {
                                  setState(() {
                                    selectedTime = time;
                                  });
                                },
                                text: "$time:00",
                              ))
                          .toList()),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 42,
              ),
              InputTextareaField(
                onChanged: (value) {},
                hint: "Note",
                prefixIcon: const Icon(Icons.description),
              ),
              const SizedBox(
                height: 42,
              ),
            ],
          ),
        ),
      ),
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
        ).copyWith(
          bottom: MediaQuery.of(context).viewInsets.bottom + 18,
        ),
        child: ElevatedButton(
          onPressed: () => context.replace(Paths.bookingDetail),
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorPallete.primary,
          ),
          child: const Text(
            "Submit",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
