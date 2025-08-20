import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/layout/layout_scaffold_default.dart';
import 'package:ren_ang/layout/layout_scaffold_with_navigation_bar.dart';
import 'package:ren_ang/router/path.dart';
import 'package:ren_ang/router/routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: "root");

final GoRouter router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: Paths.login,
  routes: [
    ...pages
        .where((page) => page.scaffold == ScaffoldType.custom)
        .map((page) => page.route)
        .toList(),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          LayoutScaffoldWithNavigationBar(navigationShell: navigationShell),
      branches: [
        ...pages
            .where((page) => page.scaffold == ScaffoldType.withNav)
            .map(
              (page) => StatefulShellBranch(
                routes: [
                  page.route,
                ],
              ),
            )
            .toList(),
      ],
    ),
    ...(pages.where((page) => page.scaffold == ScaffoldType.withBack).isNotEmpty
        ? [
            StatefulShellRoute.indexedStack(
              builder: (context, state, navigationShell) =>
                  LayoutScaffoldDefault(navigationShell: navigationShell),
              branches: [
                ...pages
                    .where((page) => page.scaffold == ScaffoldType.withBack)
                    .map(
                      (page) => StatefulShellBranch(
                        routes: [
                          page.route,
                        ],
                      ),
                    )
                    .toList(),
              ],
            ),
          ]
        : []),
  ],
);
