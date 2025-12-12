import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionItem {
  final IconData prefixIcon;
  final String optionName;
  final VoidCallback onPressed;
  final bool isLogout;

  OptionItem({
    required this.prefixIcon,
    required this.optionName,
    required this.onPressed,
    this.isLogout = false,
  });
}

/// Widget hiển thị option
class OptionItemWidget extends StatelessWidget {
  final OptionItem option;

  const OptionItemWidget({super.key, required this.option});

  @override
  Widget build(BuildContext context) {
    // Nếu là logout thì UI khác
    if (option.isLogout) {
      return Padding(
        padding: EdgeInsets.only(top: 8.h),
        child: CustomAdaptiveButton(
          backgroundColor: AppColors.transparent,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          onPressed: option.onPressed,
          preffixWidget: Icon(
            option.prefixIcon,
            color: Buttons.buttonsPrimaryFill,
            size: 24.sp,
          ),
          text: option.optionName,
          textColor: Buttons.buttonsPlainLabel,
        ),
      );
    }

    // Option bình thường
    return CustomAdaptiveButton(
      height: 48.h,
      borderColor: Miscellaneous.miscellaneousGeneralsBorder,
      backgroundColor: AppColors.transparent,
      isOpacity: true,
      onPressed: option.onPressed,
      preffixWidget: Icon(
        option.prefixIcon,
        color: Buttons.buttonsPrimaryFill,
        size: 24.sp,
      ),
      text: option.optionName,
      spacing: 12.w,
      style: Theme.of(context).textTheme.titleMedium,
      spaceBetween: true,
      suffixWidget: Icon(Icons.arrow_forward, color: Texts.textsPrimary, size: 24.sp),
    );
  }
}

/// Widget danh sách OptionItem
class OptionsList extends StatelessWidget {
  final List<OptionItem> options;

  const OptionsList({super.key, required this.options});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: options
          .map((option) => Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: OptionItemWidget(option: option),
      ))
          .toList(),
    );
  }
}
