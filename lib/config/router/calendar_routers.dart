import 'package:app_madarin_3081_staff/core/navigation/app_navigations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CalendarRouters {
  CalendarRouters._();

  static final GoRoute routers = GoRoute(
    path: '/calendar',
    pageBuilder: (context, state) {
      return buildPageWithSlideTransition(const SizedBox(), state);
    },
    routes: [
      // các route con
    ],
  );
}
