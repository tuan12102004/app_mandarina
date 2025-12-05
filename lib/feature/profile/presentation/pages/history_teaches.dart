import 'package:app_madarin_3081_staff/common/widgets/custom_appbar.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../lesson/domain/entities/lesson_session_entity.dart';

class HistoryTeaches extends StatefulWidget {
  final List<LessonSessionEntity> classroomHistory;
  const HistoryTeaches({super.key, required this.classroomHistory});

  @override
  State<HistoryTeaches> createState() => _HistoryTeachesState();
}

class _HistoryTeachesState extends State<HistoryTeaches> {
  Map<DateTime, List<ClassEntity>> groupedClasses = {};

  @override
  void initState() {
    super.initState();
    //_groupClassesByDate();
  }

  // logic để nhóm các lớp học theo ngày
 // void _groupClassesByDate() {
  //     for (var classItem in widget.classroomHistory) {
  //       if (classItem.sessionDate != null) {
  //         // Chuẩn hóa ngày về 0 giờ 0 phút để nhóm chính xác
  //         final date = DateTime(classItem.sessionDate!.year,
  //             classItem.sessionDate!.month, classItem.sessionDate!.day);
  //
  //         // Nếu ngày này chưa có trong map, tạo một list mới
  //         if (groupedClasses[date] == null) {
  //           groupedClasses[date] = [];
  //         }
  //         // Thêm lớp học vào danh sách của ngày tương ứng
  //         groupedClasses[date]!.add(classItem);
  //       }
  //     }
  //   }

  @override
  Widget build(BuildContext context) {
    final dateKeys = groupedClasses.keys.toList();

    return Scaffold(
      appBar: CustomAppbar(
        title: Text('Lịch sử dạy'),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: EdgeInsets.all(16.r),
          itemCount: dateKeys.length,
          separatorBuilder: (context, index) => SizedBox(height: 24.h),
          itemBuilder: (context, index) {
            final date = dateKeys[index];
            final classesOnThisDate = groupedClasses[date]!;

            return Column(
              spacing: 12.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  title: 'Ngày ${formatDate(date)}',
                  action: false,
                ),
                //CompleteClassCardList(
                //                   completeClassesList: classesOnThisDate,
                //                   maxLength: classesOnThisDate.length,
                //                   onPressed: (classEntity) {
                //                     context.push('/profile/history-teaches/detail-teaching',
                //                         extra: classEntity);
                //                   },
                //                   scroll: const NeverScrollableScrollPhysics(),
                //                 ),
              ],
            );
          },
        ),
      ),
    );
  }
}
