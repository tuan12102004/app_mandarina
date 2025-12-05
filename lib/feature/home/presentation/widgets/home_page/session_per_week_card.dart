import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SessionPerWeekCard extends StatelessWidget {
  const SessionPerWeekCard({super.key, required this.pendingThisWeek});
  final int pendingThisWeek;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
          side: BorderSide(width: .5.w, color: Buttons.buttonsPrimaryFill),
          borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 24.h,
          children: [
            Row(
              spacing: 12.w,
              children: [
                Text(
                  "Buổi trong tuần",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Brands.brandsPrimaryCoralRed),
                    child: Icon(
                      Icons.calendar_today,
                      color: Grayscale.grayscaleWhite,
                      size: 16.sp,
                    ))
              ],
            ),
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: pendingThisWeek.toString(),
                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge
                      ?.copyWith(fontWeight: FontWeight.w700)),
              TextSpan(
                  text: " Buổi",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600))
            ]))
          ],
        ),
      ),
    );
  }
}
