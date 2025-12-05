import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/auth_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/pages/enter_forgot_pass_page.dart';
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
          final extraData = state.extra as Map<String,dynamic>;
          return buildPageWithSlideTransition(
            EnterEmailPage(onContinue: extraData['onContinue'],),
            state,
          );
        },
      ),
      GoRoute(
        path: 'enter-otp',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            EnterOtpPage(email: extraData['email'], onCompleted: extraData['onCompleted'],),
            state,
          );
        },
      ),
      GoRoute(
        path: 'update-password',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>?; // nullable
          final email = extraData != null ? extraData['email'] as String : '';
          return buildPageWithSlideTransition(
            EnterForgotPassPage(email: email),
            state,
          );
        },
      ),
    ],
  );
}
