import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final bool action;
  final VoidCallback? onPressed;
  const SectionHeader(
      {super.key, required this.title, this.onPressed, this.action = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600)),
        if (action == true)
          CustomAdaptiveTapEffect(
            onPressed: onPressed!,
            text: "Xem tất cả",
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: Texts.textsBrand),
          ),
      ],
    );
  }
}
