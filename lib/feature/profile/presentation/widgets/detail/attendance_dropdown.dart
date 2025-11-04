import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AttendanceDropdown extends StatefulWidget {
  final List<StudentEntity> allStudents;
  final bool isPresent;
  final Color color;
  final Function(int studentId, bool newStatus) onAttendanceChanged;

  const AttendanceDropdown({
    super.key,
    required this.allStudents,
    required this.isPresent,
    required this.color,
    required this.onAttendanceChanged,
  });

  @override
  State<AttendanceDropdown> createState() => _AttendanceDropdownState();
}

class _AttendanceDropdownState extends State<AttendanceDropdown> {
  bool _isExpanded = false;
  List<StudentEntity> _filteredStudents = [];

  @override
  void didUpdateWidget(covariant AttendanceDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Nếu danh sách học sinh từ cha thay đổi, lọc lại danh sách
    if (widget.allStudents != oldWidget.allStudents) {
      _filterStudents();
    }
  }

  @override
  void initState() {
    super.initState();
    _filterStudents();
  }

  void _filterStudents() {
    setState(() {
      _filteredStudents = widget.allStudents
          .where((student) => student.isPresent == widget.isPresent)
          .toList();
    });
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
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
              color: StateColors.stateColorsError,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Vắng mặt: ${_filteredStudents.length}',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(color: Texts.textsWhite),
                  ),
                  Icon(_isExpanded ? Icons.expand_less : Icons.expand_more,
                      color: Texts.textsWhite, size: 24.sp),
                ],
              ),
            ),
          ),
        ),

        // Ds
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: Visibility(
            visible: _isExpanded,
            child: _filteredStudents.isEmpty
                ? Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Text('Không có học sinh nào.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Texts.textsTertiary,
                            fontStyle: FontStyle.italic)))
                : ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _filteredStudents.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1.h,
                      thickness: .5.w,
                      color: Grayscale.grayscaleBlack,
                    ),
                    itemBuilder: (context, index) {
                      final student = _filteredStudents[index];
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            student.name ?? 'Không có tên',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          IconButton(
                            icon: Icon(Icons.indeterminate_check_box,
                                color: StateColors.stateColorsError,
                                size: 24.sp),
                            onPressed: () {
                              widget.onAttendanceChanged(
                                  student.id, !widget.isPresent);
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
