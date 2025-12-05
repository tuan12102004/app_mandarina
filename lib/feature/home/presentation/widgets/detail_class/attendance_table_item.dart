import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../lesson/domain/entities/attendance_student_entity.dart';

class AttendanceTableItem extends StatelessWidget {
  final AttendanceStudentEntity student;
  final Function(int, bool?) onAttendanceChanged;
  const AttendanceTableItem(
      {super.key, required this.student, required this.onAttendanceChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            child: Text(
              student.fullname ?? 'Không có tên',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        Expanded(
            flex: 1,
            child: CustomAdaptiveCheckbox(
              value: student.isChecked,
              onChanged: (newValue) =>
                  onAttendanceChanged(student.id, newValue),
            )),
      ],
    );
  }
}
