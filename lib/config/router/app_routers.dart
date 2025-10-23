import 'package:app_madarin_3081_staff/config/config_router_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:go_router/go_router.dart';

class AppRouters {
  AppRouters._(); // constructor private
  static final GoRouter routers = GoRouter(
    navigatorKey: navigatorKey,

    initialLocation: '/auth/login',
    // Dành cho đi thẳng vô home
    // initialLocation: '/',
    // danh sách các route
    routes: [
      // Router của auth
      AuthRouters.routers,
      // Router vào trang chủ
      GoRoute(
          path: '/',
          pageBuilder: (context, state) =>
              buildPageWithSlideTransition(NavigationPage(), state)),

      // Router vào trang chủ
      HomeRouters.routers,
      // Router vào trang lịch
      CalendarRouters.routers,
      // Router vào trang thông báo
      NotificationRouters.routers,
      // Router vào trang cá nhân
      ProfileRouters.routers,
    ],
  );
}
