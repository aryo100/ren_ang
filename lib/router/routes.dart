import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/features/auth/presentation/change_user_screen.dart';
import 'package:ren_ang/features/auth/presentation/login_screen.dart';
import 'package:ren_ang/features/auth/presentation/pin_screen.dart';
import 'package:ren_ang/features/auth/presentation/register_screen.dart';
import 'package:ren_ang/features/booking/presentation/booking_list/booking_list_screen.dart';
import 'package:ren_ang/features/booking/presentation/add_booking/add_booking_screen.dart';
import 'package:ren_ang/features/booking/presentation/detail_booking/detail_booking_screen.dart';
import 'package:ren_ang/features/home/presentation/home_screen.dart';
import 'package:ren_ang/features/profile/presentation/profile_screen.dart';
import 'package:ren_ang/router/path.dart';

enum ScaffoldType { custom, withNav, withBack }

class Page {
  final GoRoute route;
  final ScaffoldType scaffold;
  Page({required this.route, this.scaffold = ScaffoldType.custom});
}

List<Page> pages = [
  Page(
    route: GoRoute(
      path: Paths.login,
      builder: (context, state) => const LoginScreen(),
    ),
  ),
  Page(
    route: GoRoute(
      path: Paths.register,
      builder: (context, state) => const RegisterScreen(),
    ),
  ),
  Page(
    route: GoRoute(
      path: Paths.addBooking,
      builder: (context, state) => const AddBookingScreen(),
    ),
  ),
  Page(
    route: GoRoute(
      path: Paths.bookingDetail,
      builder: (context, state) => const DetailBookingScreen(),
    ),
    scaffold: ScaffoldType.withBack
  ),
  Page(
    route: GoRoute(
      path: Paths.changeProfile,
      builder: (context, state) => const ChangeUserScreen(),
    ),
  ),
  Page(
    route: GoRoute(
      path: Paths.pin,
      builder: (context, state) => const PinScreen(),
    ),
  ),

  // Urutan berpengaruh, sesuaikan dengan variable "menus"
  Page(
    route: GoRoute(
      path: Paths.home,
      builder: (context, state) => const HomeScreen(),
    ),
    scaffold: ScaffoldType.withNav,
  ),
  Page(
    route: GoRoute(
      path: Paths.bookingList,
      builder: (context, state) => const BookingListScreen(),
    ),
    scaffold: ScaffoldType.withNav,
  ),
  Page(
    route: GoRoute(
      path: Paths.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
    scaffold: ScaffoldType.withNav,
  ),
];

class Menu {
  const Menu({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}

const menus = [
  Menu(label: "Home", icon: Icons.home),
  Menu(label: "Booking", icon: Icons.edit_calendar_rounded),
  Menu(label: "Profile", icon: Icons.person),
];
