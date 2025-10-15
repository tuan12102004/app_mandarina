import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'custom_adaptive_tap_effect.dart';
import 'custom_appbar.dart';

class CustomAuthAppbar extends StatelessWidget implements PreferredSizeWidget {
  final bool? isPop;
  const CustomAuthAppbar({super.key, this.isPop});

  @override
  Widget build(BuildContext context) {
    return CustomAppbar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      isDivider: false,
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomAdaptiveTapEffect(
            isOpacity: true,
            onPressed: () {
              final goRouter = GoRouter.of(context);

              if (goRouter.canPop()) {
                goRouter.pop();
              } else {
                // Không còn màn hình để pop → thoát app
                if (isPop != null) {
                  context.go('/auth/login');
                } else {
                  SystemNavigator.pop();
                }
              }
            },
            child: Icon(
              getAdaptiveBackIcon(context),
              size: 24.sp,
              color: Miscellaneous.miscellaneousNavBarsBgFill,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
