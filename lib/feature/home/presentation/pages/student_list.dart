import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/attendance_student_entity.dart';
import 'package:app_madarin_3081_staff/feature/lesson/presentation/blocs/lesson_bloc.dart';
import '../widgets/detail_class/attendance_table.dart';

class StudentList extends StatefulWidget {
  final int classId;
  const StudentList({super.key, required this.classId});

  @override
  State<StudentList> createState() => _StudentListState();
}

class _StudentListState extends State<StudentList> {
  final _searchController = TextEditingController();
  Timer? _debounce;
  late LessonBloc _lessonBloc;
  List<AttendanceStudentEntity> _filteredStudents = [];

  @override
  void initState() {
    super.initState();
    _lessonBloc = sl<LessonBloc>();

    // Lấy chi tiết lớp + danh sách học sinh
    _lessonBloc.add(LessonEvent.getDetailLesson(id: widget.classId));
    _lessonBloc.add(LessonEvent.getAllStudent(
      id: widget.classId,
      status: null,
      search: null,
    ));

    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      final keyword = _searchController.text.trim().toLowerCase();
      setState(() {
        _filteredStudents = _filteredStudents
            .where((s) => s.fullname.toLowerCase().contains(keyword))
            .toList();
      });
    });
  }

  void toggleAttendance(int studentId, bool? newStatus) {
    final index = _filteredStudents.indexWhere((s) => s.id == studentId);
    if (index != -1) {
      setState(() {
        _filteredStudents[index].isChecked =
            newStatus ?? !_filteredStudents[index].isChecked;
      });
    }
  }

  void _onSaveAttendance() {
    _lessonBloc.add(LessonEvent.saveAttendance(
      classId: widget.classId,
      students: _filteredStudents,
    ));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _lessonBloc,
      child: BlocBuilder<LessonBloc, LessonState>(
        builder: (context, state) {
          if (state.student.isNotEmpty && _filteredStudents.isEmpty) {
            _filteredStudents = List.from(state.student);
          }

          final lesson = state.lessonSessionEntity;

          return Scaffold(
            appBar: const CustomAppbar(title: Text('Chi tiết lớp phụ trách')),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Thời gian lớp
                    if (lesson != null &&
                        lesson.date != null &&
                        lesson.start != null &&
                        lesson.end != null)
                      Row(
                        children: [
                          Icon(Icons.access_time, size: 20.sp),
                          SizedBox(width: 8.w),
                          Text(
                            "${formatDate(lesson.date!)} - ${lesson.start} đến ${lesson.end}",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    SizedBox(height: 16.h),

                    // Search bar
                    CustomSearchBar(
                      controller: _searchController,
                      hintText: 'Tìm kiếm học sinh',
                    ),
                    SizedBox(height: 16.h),

                    // Bảng điểm danh
                    _filteredStudents.isEmpty
                        ? const Center(child: Text("Chưa có học sinh"))
                        : AttendanceTable(
                          students: _filteredStudents,
                          onAttendanceChanged: toggleAttendance,
                        )
                  ],
                ),
              ),
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: CustomAdaptiveButton(
                onPressed: _onSaveAttendance,
                width: double.infinity,
                text: "Lưu điểm danh",
              ),
            ),
          );
        },
      ),
    );
  }
}
