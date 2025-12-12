import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'option_item.dart';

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
        return OptionItemWidget(option: option);
      },
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
    );
  }
}
