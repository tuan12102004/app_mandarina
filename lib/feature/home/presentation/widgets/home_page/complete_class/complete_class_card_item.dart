import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../lesson/domain/entities/lesson_session_entity.dart';
import '../../enums/class_status.dart';

class CompleteClassCardItem extends StatelessWidget {
  final LessonSessionEntity completeClassItem;
  final VoidCallback onPressed;

  const CompleteClassCardItem({
    super.key,
    required this.completeClassItem,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final classStatus = ClassStatusExt.fromApi(
      completeClassItem.status ?? "",
    );
    final className = completeClassItem.classroom?.name ?? '';
    final courseLevel = completeClassItem.classroom?.level ?? '';
    final meetingLink = completeClassItem.classroom?.linkMeet ?? '';
    final startTime = completeClassItem.start ?? '';
    final endTime = completeClassItem.end ?? '';
    final sessionDateText =
    completeClassItem.date != null ? formatDateEEEE(completeClassItem.date!) : '';

    String timeRange = (startTime.isNotEmpty && endTime.isNotEmpty)
        ? "${formatLessonTime(startTime)} - ${formatLessonTime(endTime)}"
        : "N/A";

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ngày + trạng thái
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                sessionDateText,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                classStatus.status,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600, color: classStatus.statusColor),
              )
            ],
          ),
          SizedBox(height: 8.h),
          // Tên lớp + thời gian
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                className,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                timeRange,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              )
            ],
          ),
          SizedBox(height: 4.h),
          Text(courseLevel, style: Theme.of(context).textTheme.bodyMedium),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text('Link: $meetingLink',
                    style: Theme.of(context).textTheme.bodyMedium,
                    overflow: TextOverflow.ellipsis),
              ),
              CustomAdaptiveTapEffect(
                text: "(Xem chi tiết)",
                onPressed: onPressed,
              ),
            ],
          )
        ],
      ),
    );
  }
}
