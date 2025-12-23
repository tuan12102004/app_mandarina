import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../lesson/domain/entities/lesson_session_entity.dart';

class ScheduleCard extends StatelessWidget {
  final LessonSessionEntity scheduleCard;
  const ScheduleCard({super.key, required this.scheduleCard});

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }

  String _formatTime(String time) {
    return time.split(':').take(2).join(':');
  }

  @override
  Widget build(BuildContext context) {
    final hasDate = scheduleCard.date != null;
    final hasStart = scheduleCard.start != null;
    final hasEnd = scheduleCard.end != null;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(width: .5.w, color: Buttons.buttonsPrimaryFill),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8.h,
          children: [
            Row(
              spacing: 11.w,
              children: [
                Icon(Icons.calendar_month_outlined, size: 20.sp),
                Text(
                  "Lịch dạy",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            Text(
              (hasDate && hasStart && hasEnd)
                  ? "${_formatDate(scheduleCard.date!)} - ${_formatTime(scheduleCard.start!)} - ${_formatTime(scheduleCard.end!)}"
                  : "N/A",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            GestureDetector(
              onTap: () {
                final link = scheduleCard.classroom?.linkMeet;
                if (link != null && link.isNotEmpty) {
                  launchURL(context, Uri.parse(link));
                }
              },
              child: Text(
                "Link: ${scheduleCard.classroom?.linkMeet ?? "Chưa có"}",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            )
          ],
        ),
      ),
    );
  }
}
