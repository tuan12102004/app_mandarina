import 'package:app_madarin_3081_staff/core/navigation/app_navigations.dart';
import 'package:app_madarin_3081_staff/feature/notification/presentation/pages/detail_noti_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../common/blocs/paginator/paginator_bloc.dart';
import '../../core/usecase/usecase.dart';
import '../../feature/notification/domain/entities/notificatione_entity.dart';
import '../../feature/notification/presentation/bloc/notification_bloc.dart';

class NotificationRouters {
  NotificationRouters._();

  static final GoRoute routers = GoRoute(
      path: '/notification',
      pageBuilder: (context, state) =>
          buildPageWithSlideTransition(SizedBox(), state),
      routes: [
        GoRoute(
          path: 'detail-notification',
          pageBuilder: (context, state) {
            final data = state.extra as Map<String, dynamic>? ?? {};

            final id = data['id'] as int;
            return buildPageWithSlideTransition(
              NotificationDetailPage(
                id: id,
              ),
              state,
            );
          },
        )
      ]);
}
