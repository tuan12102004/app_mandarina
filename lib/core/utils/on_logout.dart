
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../common/enums/shared_prefs_key.dart';
import '../di/service_locator.dart';
import '../services/shared_prefs_service.dart';

void onLogout(BuildContext context) async {
  final languageCode = sl<SharedPrefsService>().getString(SharedPrefsKey.lang);
  sl<SharedPrefsService>().clearLocalData();
  await resetSl();
  if (context.mounted) {
    // Resave language code
    sl<SharedPrefsService>().saveString(
      SharedPrefsKey.lang,
      languageCode ?? 'vi',
    );

    // Navigate to the login page
    context.go('/auth/login');
  }
}
