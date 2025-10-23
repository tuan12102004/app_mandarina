import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/enums/class_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HorizontalCardItem extends StatelessWidget {
  final TodayClassEntity todayClassItem;
  const HorizontalCardItem({super.key, required this.todayClassItem});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16.w,
        children: [
          SizedBox(
            width: 80.w,
            child: AspectRatio(
              aspectRatio: 1 / 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                      image: AssetImage(todayClassItem.imageUrl),
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.high),
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8.h,
                children: [
                  Text(
                    todayClassItem.status.status,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: StateColors.stateColorsInfo,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Mã lớp: ${todayClassItem.classCode}",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Text(
                        "${formatTime(todayClassItem.startTime)} - ${formatTime(todayClassItem.endTime)}",
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(todayClassItem.courseName,
                          style: Theme.of(context).textTheme.labelMedium),
                      Text("${todayClassItem.studentCount} học viên",
                          style: Theme.of(context).textTheme.labelMedium),
                    ],
                  ),
                  Text("Link: ${todayClassItem.meetingLink}",
                      style: Theme.of(context).textTheme.labelMedium),
                  SizedBox(
                    height: 4.h,
                  ),
                  CustomAdaptiveTapEffect(
                    isPositionTitle: true,
                    onPressed: () {
                      context.push(
                        '/home/detail-class',
                        extra: {
                          'detailClass': todayClassItem,
                        },
                      );
                    },
                    text: "Xem chi tiết",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(color: Texts.textsBrand),
                    suffixWidget: Icon(
                      Icons.arrow_forward,
                      color: Texts.textsBrand,
                    ),
                  ),
                ]),
          ),
        ],
      ),
    );
  }
}
