import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../home/presentation/widgets/enums/class_status.dart';
import '../../../../lesson/domain/entities/lesson_session_entity.dart';

class ClassCardItem extends StatelessWidget {
  final LessonSessionEntity classItem;
  final VoidCallback onPressed;

  const ClassCardItem({
    super.key,
    required this.classItem,
    required this.onPressed,
  });

  String truncateClassCode(String code) {
    if (code.length <= 10) return code;
    return "${code.substring(0, 10)}...";
  }
  String formatTime(String time) {
    if (time.contains(':')) {
      final parts = time.split(':');
      if (parts.length >= 2) return "${parts[0]}:${parts[1]}";
    }
    return time;
  }

  @override
  Widget build(BuildContext context) {
    // Status enum
    final classStatus = ClassStatusExt.fromApi(
      classItem.status ?? "",
    );

    final statusText = classStatus.status;
    final statusColor = classStatus.statusColor;

    final className = truncateClassCode(classItem.classroom?.name ?? '');
    final courseLevel = classItem.classroom?.level ?? '';
    final meetingLink = classItem.classroom?.linkMeet ?? '';
    String timeRangeStart = "N/A";
    String timeRangeEnd = "N/A";
    if (classItem.classroom?.schedule != null && classItem.classroom!.schedule!.isNotEmpty) {
      final first = classItem.classroom!.schedule!.first;
      if (first.start != null && first.end != null) {
        final start = formatTime(first.start!);
        final end = formatTime(first.end!);
        timeRangeStart = start;
        timeRangeEnd = end;
      }
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border(
          left: BorderSide(color: Buttons.buttonsPrimaryFill,width: 8.w),
          top: BorderSide(color: Buttons.buttonsPrimaryFill,width: 2.w),
          right: BorderSide(color: Buttons.buttonsPrimaryFill,width: 2.w),
          bottom: BorderSide(color: Buttons.buttonsPrimaryFill,width: 2.w),
        )
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nội dung chính
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12.h,
              children: [
                // Mã lớp + thời gian
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        "Lớp: $className",
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      timeRangeStart,
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      courseLevel,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      timeRangeEnd,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                // Link Meet
                Text(
                  "Link: $meetingLink",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Texts.textsSecondary
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      statusText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                    CustomAdaptiveTapEffect(
                      isPositionTitle: true,
                      onPressed: onPressed,
                      text: "(Xem chi tiết)",
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(color: Texts.textsBrand),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
