import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/enums/class_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompleteClassCardItem extends StatelessWidget {
  final CompleteClassEntity completeClassItem;
  const CompleteClassCardItem({super.key, required this.completeClassItem});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              formatDateEEEE(completeClassItem.sessionDate),
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              completeClassItem.status.status,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: StateColors.stateColorsSuccess),
            )
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              completeClassItem.className,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              "${formatTime(completeClassItem.startTime)} - ${formatTime(completeClassItem.endTime)}",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            )
          ],
        ),
        Text(completeClassItem.courseName,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.left),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              completeClassItem.meetingLink,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            CustomAdaptiveTapEffect(text: "(Xem chi tiết)", onPressed: () {})
          ],
        )
      ],
    );
  }
}
