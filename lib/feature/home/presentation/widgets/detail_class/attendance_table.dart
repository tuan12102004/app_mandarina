import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/student_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/detail_class/attendance_table_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../lesson/domain/entities/attendance_student_entity.dart';

class AttendanceTable extends StatelessWidget {
  final List<AttendanceStudentEntity> students;
  final Function(int, bool?) onAttendanceChanged;
  const AttendanceTable(
      {super.key, required this.students, required this.onAttendanceChanged});

  @override
  Widget build(BuildContext context) {
    if (students.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(32.r),
        child: Center(
          child: Text(
            'Không tìm thấy học sinh nào.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Grayscale.grayscaleBlack, width: 1.5.w),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
          _buildHeader(context), // header cố định
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: 500.h),
        child: ListView.separated(
          itemCount: students.length, // chỉ students thôi
          separatorBuilder: (_, __) => Divider(
            color: Grayscale.grayscaleBlack,
            thickness: 1.5.w,
          ),
          itemBuilder: (context, index) {
            final student = students[index];
            return AttendanceTableItem(
              student: student,
              onAttendanceChanged: onAttendanceChanged,
            );
          },
        ),
      ),
      ],
    ),

    ),
    );

  }

  Widget _buildHeader(BuildContext context) {
    final headerTextStyle = Theme.of(context).textTheme.bodyMedium;

    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Grayscale.grayscaleBlack, width: 1.5.w),
          ),
        ),
        child: Row(
          children: [
            Expanded(
                flex: 3,
                child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 40.w, vertical: 8.h),
                    child: Center(
                      child: Text(
                        'Tên',
                        style: headerTextStyle,
                      ),
                    ))),
            // Đường kẻ dọc
            VerticalDivider(
              color: Grayscale.grayscaleBlack,
              thickness: 1.5.w,
              width: 1.5.w, // Chiếm không gian ngang là 1.5
            ),
            Expanded(
              flex: 1,
              child: Center(
                child: Text('Điểm danh', style: headerTextStyle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
