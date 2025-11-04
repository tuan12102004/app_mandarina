import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAdaptiveCheckbox extends StatelessWidget {
  final bool value;
  final void Function(bool?)? onChanged;
  final double scale;

  const CustomAdaptiveCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.scale = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Checkbox.adaptive(
        value: value,
        onChanged: onChanged,
        visualDensity: VisualDensity.compact,
        activeColor: AppColors.miscellaneousCheckBoxFill,
        checkColor: AppColors.buttonsPrimaryLabel,
        fillColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.miscellaneousCheckBoxFill;
          }
          return AppColors.transparent;
        }),
        side: BorderSide(
            color: AppColors.miscellaneousCheckBoxStroke, width: 1.w),
      ),
    );
  }
}
