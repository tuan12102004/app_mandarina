import 'package:app_madarin_3081_staff/config/config_router_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:go_router/go_router.dart';
import '../../common/enums/shared_prefs_key.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AppRouters {
  AppRouters._(); // constructor private
  static final GoRouter routers = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/auth/login',
    redirect: (context, state) {
      final String currrentPath = state.uri.path;
      final token = sl<SharedPrefsService>().getString(
        SharedPrefsKey.accessToken,
      );
      if (token == null || JwtDecoder.isExpired(token)) {
        return currrentPath.contains('/auth') ? null : '/auth/login';
      } else if (currrentPath.contains('/auth')) {
        return '/';
      }
      return null;
    },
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
