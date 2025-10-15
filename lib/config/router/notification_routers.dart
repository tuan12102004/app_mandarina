import 'package:app_madarin_3081_staff/core/navigation/app_navigations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NotificationRouters {
  NotificationRouters._();

  static final GoRoute routers = GoRoute(
    path: '/notification',
    pageBuilder:
        (context, state) => buildPageWithSlideTransition(SizedBox(), state),
    
  );
}
