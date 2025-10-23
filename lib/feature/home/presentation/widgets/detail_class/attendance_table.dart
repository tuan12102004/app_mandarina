import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/student_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AttendanceTable extends StatelessWidget {
  final List<StudentEntity> students;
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
            _buildHeader(context),
            ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return Divider(
                  color: Grayscale.grayscaleBlack,
                  thickness: 1.5.w,
                );
              },
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: students.length,
              itemBuilder: (context, index) {
                return _buildStudentRow(context, students[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final headerTextStyle = Theme.of(context).textTheme.bodyMedium;

    return Container(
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
                  child: Text(
                    'Tên',
                    style: headerTextStyle,
                    textAlign: TextAlign.center,
                  ))),
          Container(
              // Đường kẻ dọc
              width: 1.5.w,
              height: 36.h,
              color: Grayscale.grayscaleBlack),
          Expanded(
            flex: 1,
            child: Center(
              child: Text('Điểm danh',
                  style: headerTextStyle, textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentRow(BuildContext context, StudentEntity student) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            child: Text(
              student.name ?? 'Không có tên',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        Expanded(
            flex: 1,
            child: CustomAdaptiveCheckbox(
              value: student.isPresent,
              onChanged: (newValue) =>
                  onAttendanceChanged(student.id, newValue),
            )),
      ],
    );
  }
}
