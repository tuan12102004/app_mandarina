import 'package:app_madarin_3081_staff/core/navigation/app_navigations.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/pages/detail_teaching.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/pages/history_teaches.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../feature/lesson/domain/entities/lesson_session_entity.dart';


class ProfileRouters {
  ProfileRouters._();

  static final GoRoute routers = GoRoute(
      path: '/profile',
      pageBuilder: (context, state) =>
          buildPageWithSlideTransition(SizedBox(), state),
      routes: [
        GoRoute(
            path: 'history-teaches',
            pageBuilder: (context, state) {
              final classroomHistory = state.extra as List<LessonSessionEntity>;
              return buildPageWithSlideTransition(
                  HistoryTeaches(classroomHistory: classroomHistory), state);
            },
            routes: [
              GoRoute(
                path: 'detail-teaching',
                pageBuilder: (context, state) {
                  final detailTeaching = state.extra as LessonSessionEntity;
                  return buildPageWithSlideTransition(
                      DetailTeaching(detailTeaching: detailTeaching), state);
                },
              )
            ])
      ]);
}
