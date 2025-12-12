import 'package:app_madarin_3081_staff/core/navigation/app_navigations.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/pages/change_password_page.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/pages/contact_page.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/pages/edit_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../feature/profile/domain/entities/profile_entity.dart';
import '../../feature/profile/presentation/pages/change_email_otp_page.dart';
import '../../feature/profile/presentation/pages/change_email_page.dart';

class ProfileRouters {
  ProfileRouters._();

  static final GoRoute routers = GoRoute(
    path: '/profile',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(SizedBox(), state),
    routes: [
      GoRoute(
        path: 'edit-profile',
        pageBuilder: (context, state) {
          final profile = state.extra as ProfileEntity?;
          if (profile == null) return buildPageWithSlideTransition(SizedBox(), state);

          return buildPageWithSlideTransition(
            EditProfilePage(profile: profile),
            state,
          );
        },
        routes: [
          GoRoute(
            path: 'change-email',
            pageBuilder: (context, state) {
              final extraData = state.extra as Map<String, dynamic>? ?? {};
              final onContinue = extraData['onContinue'] as void Function(BuildContext, String);

              return buildPageWithSlideTransition(
                ChangeEmailPage(onContinue: onContinue),
                state,
              );
            },
          ),
          GoRoute(
            path: 'change-email-otp',
            pageBuilder: (context, state) {
              final data = state.extra as Map<String, dynamic>? ?? {};
              return buildPageWithSlideTransition(
                ChangeEmailOtpPage(
                  email: data['email'] ?? '',
                  onEmailChanged: data['onEmailChanged'] ?? (_) {},
                ),
                state,
              );
            },
          ),        ],
      ),
      GoRoute(
        path: 'change-password',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(ChangePasswordPage(), state),
      ),
      GoRoute(
        path: 'contact',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(ContactPage(), state),
      ),
    ],
  );
}
