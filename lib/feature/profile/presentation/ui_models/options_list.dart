import 'package:app_madarin_3081_staff/feature/profile/presentation/ui_models/option_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionsList extends StatelessWidget {
  final List<OptionItem> options;

  const OptionsList({super.key, required this.options});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: options.length,
      itemBuilder: (context, index) {
        final option = options[index];
        return OptionItem(
          prefixIcon: option.prefixIcon,
          optionName: option.optionName,
          onPressed: option.onPressed,
          isLogout: option.isLogout,
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
    );
  }
}
