import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/widgets/detail/attendance_dropdown.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../home/domain/entities/student_entity.dart';


class DetailTeaching extends StatefulWidget {
  final LessonSessionEntity detailTeaching;

  const DetailTeaching({super.key, required this.detailTeaching});

  @override
  State<DetailTeaching> createState() => _DetailTeachingState();
}

class _DetailTeachingState extends State<DetailTeaching> {
  late List<StudentEntity> _attendanceList;

  @override
  void initState() {
    super.initState();
    // Khởi tạo danh sách trong initState
    _attendanceList = List.generate(
      32,
      (index) {
        final bool isPresent = index < 30;
        return StudentEntity(
          id: index + 1,
          name: index == 30
              ? 'Phùng Ái Nguyên'
              : (index == 31 ? 'Lê Phan' : 'Học sinh ${index + 1}'),
          isPresent: isPresent,
        );
      },
    );
  }

  void _updateStudentAttendance(int studentId, bool newStatus) {
    setState(() {
      // Tạo bản sao MỚI của danh sách hiện tại
      final newList = List<StudentEntity>.from(_attendanceList);

      // Tìm index trong danh sách mới
      final index = newList.indexWhere((s) => s.id == studentId);

      // Cập nhật phần tử trong danh sách MỚI
      if (index != -1) {
        newList[index] = newList[index].copyWith(isPresent: newStatus);
      }

      // Gán state cũ bằng danh sách HOÀN TOÀN MỚI
      _attendanceList = newList;
    });
  }

  // Getter để đếm số học sinh có mặt
  int get _presentCount {
    return _attendanceList.where((student) => student.isPresent ?? true).length;
  }

  // // Getter để đếm số học sinh vắng mặt
  // int get _absentCount {
  //   return _attendanceList
  //       .where((student) => !(student.isPresent ?? false))
  //       .length;
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          "Chi tiết lịch dạy",
        ),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
            child: Column(
              spacing: 32.h,
              children: [
                Column(
                  spacing: 16.h,
                  children: [
                    // img
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.asset(
                        Assets.images.detailImg.path,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Mã lớp: ${widget.detailTeaching}',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    )),
                            Text(
                              widget.detailTeaching.status.toString(),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.red),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8.w,
                          children: [
                            Icon(
                              Icons.people_alt_outlined,
                              size: 20.sp,
                            ),
                            Text(
                                '${widget.detailTeaching} học sinh',
                                style: Theme.of(context).textTheme.bodyLarge),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
                ScheduleCard(scheduleCard: widget.detailTeaching),
                Column(
                  spacing: 16.h,
                  children: [
                    SectionHeader(
                      title: 'Điểm danh học sinh',
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                            color: StateColors.stateColorsSuccess,
                            borderRadius: BorderRadius.circular(12.r)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 12.h, horizontal: 16.w),
                          child: Text('Có mặt: $_presentCount',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(color: Texts.textsWhite)),
                        ),
                      ),
                    ),
                   // AttendanceDropdownWidget(
                    //                       allStudents: _attendanceList,
                    //                       isPresent: false,
                    //                       color: StateColors.stateColorsError,
                    //                       onAttendanceChanged: _updateStudentAttendance,
                    //                     ),
                  ],
                ),
              ],
            )),
      )),
    );
  }
}
