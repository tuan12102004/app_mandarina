import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class StudentList extends StatefulWidget {
  final ClassEntity schedule;
  const StudentList({super.key, required this.schedule});

  @override
  State<StudentList> createState() => _StudentListState();
}

class _StudentListState extends State<StudentList> {
  final _searchController = TextEditingController();
  final _debouncer = Debouncer(seconds: 2);

  //fake data
  final List<StudentEntity> allStudents = [
    StudentEntity(id: 1, name: 'quyên', isPresent: false),
    StudentEntity(id: 2, name: 'quân', isPresent: true),
    StudentEntity(id: 3, name: 'nam', isPresent: false),
    StudentEntity(id: 4, name: 'thư', isPresent: true),
    StudentEntity(id: 5, name: 'ngọc', isPresent: false),
    StudentEntity(id: 6, name: 'minh', isPresent: true),
  ];

  List<StudentEntity> _filteredStudents = [];
  @override
  void initState() {
    super.initState();
    _filteredStudents = allStudents;
  }

  @override
  void dispose() {
    _debouncer.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debouncer.run(() {
      if (query.isEmpty) {
        setState(() {
          _filteredStudents = allStudents;
        });
        return;
      }

      final filteredList = allStudents.where((studentName) {
        final nameLower = studentName.name?.toLowerCase();
        final queryLower = query.toLowerCase();
        return nameLower!.contains(queryLower);
      }).toList();

      setState(() {
        _filteredStudents = filteredList;
      });
    });
  }

  void toggleAttendance(int studentId, bool? newStatus) {
    setState(() {
      // Cập nhật cả 2 danh sách để đảm bảo dữ liệu luôn đồng bộ
      final indexInAll = allStudents.indexWhere((s) => s.id == studentId);
      if (indexInAll != -1) {
        allStudents[indexInAll] =
            allStudents[indexInAll].copyWith(isPresent: newStatus ?? false);
      }

      final indexInFiltered =
          _filteredStudents.indexWhere((s) => s.id == studentId);
      if (indexInFiltered != -1) {
        _filteredStudents[indexInFiltered] = _filteredStudents[indexInFiltered]
            .copyWith(isPresent: newStatus ?? false);
      }
    });
  }

  void _onSaveAttendance() {
    context.pop(allStudents);
    showAppSnackbar(
      context,
      content: "Lưu điểm danh thành công!",
      snackbarType: SnackbarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: Scaffold(
          appBar: const CustomAppbar(
            title: Text('Chi tiết lớp phụ trách'),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 8.w,
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 24.sp,
                          ),
                          Text(
                            (widget.schedule.sessionDate != null &&
                                    widget.schedule.startTime != null &&
                                    widget.schedule.endTime != null)
                                ? "${formatDate(widget.schedule.sessionDate!)} - ${formatTime(widget.schedule.startTime!)} - ${formatTime(widget.schedule.endTime!)}"
                                : "N/A",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      Text(
                          'Mã lớp: ${widget.schedule.classCode} - ${widget.schedule.studentCount} học sinh',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  )),
                    ],
                  ),
                  Column(
                    spacing: 16.h,
                    children: [
                      CustomSearchBar(
                        controller: _searchController,
                        hintText: 'Tìm kiếm học sinh',
                        onChanged: _onSearchChanged,
                      ),
                      AttendanceTable(
                        students: _filteredStudents,
                        onAttendanceChanged: toggleAttendance,
                      )
                    ],
                  )
                ],
              ),
            ),
          )),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: CustomAdaptiveButton(
              onPressed: _onSaveAttendance,
              width: double.infinity,
              text: "Lưu điểm danh",
            ),
          )),
    );
  }
}
