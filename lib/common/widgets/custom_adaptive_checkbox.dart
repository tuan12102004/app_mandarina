import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAdaptiveCheckbox extends StatelessWidget {
  final bool value;
  final void Function(bool?)? onChanged;
  
  const CustomAdaptiveCheckbox({
    super.key,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox.adaptive(
      value: value,
      onChanged: onChanged,
      visualDensity: VisualDensity.compact,
      activeColor: AppColors.miscellaneousCheckBoxFill,
      checkColor: AppColors.buttonsPrimaryLabel,
      fillColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.miscellaneousCheckBoxFill;
        }
        return Colors.transparent;
      }),
      side: BorderSide(color: AppColors.miscellaneousCheckBoxStroke, width: 2.w),
    );
  }
}
