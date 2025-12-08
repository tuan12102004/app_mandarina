import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';

class WeekdaysRow extends StatelessWidget {
  final List<String> weekdays = ["T2", "T3", "T4", "T5", "T6", "T7", "CN"];

  WeekdaysRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
            bottom: BorderSide(
                color: Miscellaneous.miscellaneousGeneralsBorder,
                width: 0.5.w)),
      ),
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        children: weekdays
            .map((day) => Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Texts.textsTertiary,
                          ),
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }
}
