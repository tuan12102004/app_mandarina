import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../gen/assets.gen.dart';
import '../../../../../lesson/domain/entities/lesson_session_entity.dart';
import '../../enums/class_status.dart';

class HorizontalCardItem extends StatelessWidget {
  final LessonSessionEntity todayClassItem;
  final VoidCallback onPressed;

  const HorizontalCardItem({
    super.key,
    required this.todayClassItem,
    required this.onPressed,
  });

  String truncateClassCode(String code) {
    if (code.length <= 6) return code;
    return "${code.substring(0, 6)}...";
  }

  /// Format thời gian bỏ giây, chỉ giữ HH:mm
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
      todayClassItem.classroom?.status ?? "",
    );

    final statusText = classStatus.status;
    final statusColor = classStatus.statusColor;

    final classCode = truncateClassCode(todayClassItem.classroom?.code ?? '');
    final courseLevel = todayClassItem.classroom?.level ?? '';
    final studentCount = todayClassItem.classroom?.maxStudents ?? 0;
    final meetingLink = todayClassItem.classroom?.linkMeet ?? '';
    final imageUrl =
        todayClassItem.classroom?.imageUrl ?? Assets.images.defaultAvatar.path;
    String timeRange = "N/A";
    if (todayClassItem.start != null && todayClassItem.end != null) {
      final start = formatTime(todayClassItem.start!);
      final end = formatTime(todayClassItem.end!);
      timeRange = "$start - $end";
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar
          SizedBox(
            width: 80.w,
            child: ClipOval(
              child: CustomCachedImage(
                imagePath: (imageUrl.startsWith('http'))
                    ? imageUrl
                    : null,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 16.w),

          // Nội dung chính
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status
                Text(
                  statusText,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                ),
                SizedBox(height: 8.h),
                // Mã lớp + thời gian
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        "Mã lớp: $classCode",
                        style: Theme.of(context).textTheme.labelMedium,
                        overflow: TextOverflow.ellipsis, // bỏ ký tự thừa
                      ),
                    ),
                    Text(
                      timeRange,
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),

                // Level + số học viên
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      courseLevel,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    Text(
                      "$studentCount học viên",
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                ),
                SizedBox(height: 4.h),

                // Link Meet
                Text(
                  "Link: $meetingLink",
                  style: Theme.of(context).textTheme.labelMedium,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),

                // Xem chi tiết
                CustomAdaptiveTapEffect(
                  isPositionTitle: true,
                  onPressed: onPressed,
                  text: "Xem chi tiết",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: Texts.textsBrand),
                  suffixWidget: Icon(
                    Icons.arrow_forward,
                    color: Texts.textsBrand,
                    size: 16.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
