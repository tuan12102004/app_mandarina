import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleCard extends StatelessWidget {
  final ClassEntity scheduleCard;
  const ScheduleCard({super.key, required this.scheduleCard});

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
                Icon(
                  Icons.calendar_month_outlined,
                  size: 20.sp,
                ),
                Text(
                  "Lịch dạy",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            Text(
                (scheduleCard.sessionDate != null &&
                        scheduleCard.startTime != null &&
                        scheduleCard.endTime != null)
                    ? "${formatDate(scheduleCard.sessionDate!)} - ${formatTime(scheduleCard.startTime!)} - ${formatTime(scheduleCard.endTime!)}"
                    : "N/A",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
            Text("Link: ${scheduleCard.meetingLink}",
                style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
