import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottomBarButton extends StatelessWidget {
  final String title;
  final Color? textColor;
  final Icon? icon;
  final bool? isBorderTop;
  final bool? isBoxShadowTop;
  final Color? backgroundColor;
  final VoidCallback onPressed;
  const CustomBottomBarButton(
      {super.key,
      required this.onPressed,
      required this.title,
      this.icon,
      this.isBorderTop = false,
      this.isBoxShadowTop = false,
      this.backgroundColor,
      this.textColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
            color: Backgrounds.backgroundsPrimary,
            boxShadow: [
              if (isBoxShadowTop == true)
                BoxShadow(
                  color: AppColors.miscellaneousGeneralsBorder
                      .withValues(alpha: 0.2),
                  spreadRadius: 0,
                  blurRadius: 10,
                  offset: Offset(0, 1),
                ),
            ],
            border: Border(
              top: BorderSide(
                  width: isBorderTop == false ? 0 : 0.6.w,
                  color: AppColors.miscellaneousGeneralsBorder
                      .withValues(alpha: 0.3)),
            )),
        child: SafeArea(
          minimum: EdgeInsets.all(16.w),
          child: CustomAdaptiveButton(
            text: title,
            textColor: textColor,
            preffixWidget: icon,
            backgroundColor: backgroundColor ?? Buttons.buttonsPrimaryFill,
            onPressed: onPressed,
          ),
        ),
      ),
    );
  }
}
