import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final void Function() onPressed;
  final bool isPressed;

  const BottomNavButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    this.isPressed = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomAdaptiveTapEffect(
      isOpacity: true,
      onPressed: onPressed,
      child: Column(
        spacing: 4.h,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isPressed
                ? Miscellaneous.miscellaneousTabBarsTabSelected
                : Miscellaneous.miscellaneousTabBarsTabUnselected,
            size: 24.sp,
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall!.copyWith(
                  color: isPressed
                      ? Miscellaneous.miscellaneousTabBarsTabSelected
                      : Miscellaneous.miscellaneousTabBarsTabUnselected,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
