import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../lesson/domain/entities/attendance_student_entity.dart';

class AttendanceDropdownWidget extends StatefulWidget {
  final List<AttendanceStudentEntity> students;
  final bool isPresent;
  final Color color;
  final Function(AttendanceStudentEntity student, bool newStatus) onAttendanceChanged;

  const AttendanceDropdownWidget({
    super.key,
    required this.students,
    required this.isPresent,
    required this.color,
    required this.onAttendanceChanged,
  });

  @override
  State<AttendanceDropdownWidget> createState() => _AttendanceDropdownWidgetState();
}

class _AttendanceDropdownWidgetState extends State<AttendanceDropdownWidget> {
  bool _isExpanded = false;
  late List<AttendanceStudentEntity> _filteredStudents;

  @override
  void initState() {
    super.initState();
    _filterStudents();
  }

  @override
  void didUpdateWidget(covariant AttendanceDropdownWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.students != oldWidget.students) {
      _filterStudents();
    }
  }

  void _filterStudents() {
    _filteredStudents = widget.students.where((s) => s.isChecked == widget.isPresent).toList();
  }

  void _toggleExpansion() {
    setState(() => _isExpanded = !_isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        InkWell(
          onTap: _toggleExpansion,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: widget.color,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.isPresent
                        ? 'Có mặt: ${_filteredStudents.length}'
                        : 'Vắng mặt: ${_filteredStudents.length}',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(color: Colors.white),
                  ),
                  Icon(_isExpanded ? Icons.expand_less : Icons.expand_more,
                      color: Colors.white, size: 24.sp),
                ],
              ),
            ),
          ),
        ),
        // List
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: Visibility(
            visible: _isExpanded,
            child: _filteredStudents.isEmpty
                ? Padding(
              padding: EdgeInsets.all(16.w),
              child: Text(
                'Không có học sinh nào.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            )
                : ListView.separated(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _filteredStudents.length,
              separatorBuilder: (context, index) => Divider(
                height: 1.h,
                thickness: .5.w,
                color: Colors.grey,
              ),
              itemBuilder: (context, index) {
                final student = _filteredStudents[index];
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      student.fullname ?? 'Không có tên',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    IconButton(
                      icon: Icon(
                        student.isChecked
                            ? Icons.check_box
                            : Icons.indeterminate_check_box,
                        color: student.isChecked
                            ? Colors.green
                            : Colors.red,
                        size: 24.sp,
                      ),
                      onPressed: () {
                        widget.onAttendanceChanged(
                            student, !student.isChecked);
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
