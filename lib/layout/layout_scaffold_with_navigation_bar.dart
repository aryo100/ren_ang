import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/router/routes.dart';

class LayoutScaffoldWithNavigationBar extends StatelessWidget {
  const LayoutScaffoldWithNavigationBar(
      {required this.navigationShell, Key? key})
      : super(key: key ?? const ValueKey<String>("LayoutScaffold"));

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ]),
        child: BottomNavigationBar(
          currentIndex: navigationShell.currentIndex,
          onTap: navigationShell.goBranch,
          backgroundColor: Colors.white,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: menus
              .map(
                (menu) => BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Column(
                      children: [
                        Icon(menu.icon, size: 32, color: ColorPallete.primary),
                        const SizedBox(height: 5),
                        navigationShell.currentIndex == menus.indexOf(menu)
                            ? (Container(
                                decoration: BoxDecoration(
                                  color: ColorPallete.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 5,
                                width: 48,
                              ))
                            : (const SizedBox(
                                height: 5,
                              )),
                      ],
                    ),
                  ),
                  label: "",
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
