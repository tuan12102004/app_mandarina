import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionItem extends StatelessWidget {
  final String optionName;
  final IconData prefixIcon;
  final VoidCallback onPressed;
  final bool isLogout;

  const OptionItem({
    super.key,
    required this.prefixIcon,
    required this.optionName,
    required this.onPressed,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return isLogout
        ? Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: CustomAdaptiveButton(
              backgroundColor: AppColors.transparent,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              onPressed: onPressed,
              preffixWidget: Icon(
                prefixIcon,
                color: Buttons.buttonsPrimaryFill,
                size: 24.sp,
              ),
              text: optionName,
              textColor: Buttons.buttonsPlainLabel,
            ),
          )
        : CustomAdaptiveButton(
            height: 48.h,
            borderColor: Miscellaneous.miscellaneousGeneralsBorder,
            backgroundColor: AppColors.transparent,
            isOpacity: true,
            onPressed: onPressed,
            preffixWidget: Icon(
              prefixIcon,
              color: Buttons.buttonsPrimaryFill,
              size: 24.sp,
            ),
            text: optionName,
            spacing: 12.w,
            style: Theme.of(context).textTheme.titleMedium,
            spaceBetween: true,
            suffixWidget: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward,
                  color: Texts.textsPrimary, size: 24.sp),
            ));
  }
}
