import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthRouters {
  AuthRouters._();

  static final GoRoute routers = GoRoute(
    path: '/auth',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(SizedBox(), state),
    routes: [
      GoRoute(
        path: 'login',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const LoginPage(), state),
      ),
      GoRoute(
        path: 'forgot-pass',
        pageBuilder: (context, state) {
          return buildPageWithSlideTransition(
            EnterEmailPage(),
            state,
          );
        },
      ),
       GoRoute(
        path: 'enter-otp',
        pageBuilder: (context, state) {
          final email = state.extra is String ? state.extra as String : '';
          return buildPageWithSlideTransition(
            EnterOtpPage(email: email),
            state,
          );
        },
      ),
    ],
  );
}
