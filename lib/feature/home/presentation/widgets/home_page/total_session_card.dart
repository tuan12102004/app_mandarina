import 'package:app_madarin_3081_staff/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TotalSessionCard extends StatelessWidget {
  const TotalSessionCard({super.key, required this.texTotalPending});
  final int texTotalPending;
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
        child: Column(mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 24.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12.w,
              children: [
                Text(
                  "Tổng số buổi",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Brands.brandsPrimaryCoralRed),
                    child: Icon(
                      Icons.class_outlined,
                      color: Grayscale.grayscaleWhite,
                      size: 16.sp,
                    ))
              ],
            ),
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: texTotalPending.toString(),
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
