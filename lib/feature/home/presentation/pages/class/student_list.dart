import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/attendance_student_entity.dart';
import 'package:app_madarin_3081_staff/feature/lesson/presentation/blocs/lesson_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/detail_class/attendance_table.dart';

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
  bool _isFirstLoad = true;


  @override
  void initState() {
    super.initState();
    _lessonBloc = sl<LessonBloc>();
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
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      final keyword = _searchController.text.trim();

      if (_isFirstLoad && keyword.isEmpty) return;

      _isFirstLoad = false;

      _lessonBloc.add(LessonEvent.getAllStudent(
        id: widget.classId,
        status: null,
        search: keyword.isEmpty ? null : keyword,
      ));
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
    showLoading(context);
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
      child: BlocListener<LessonBloc, LessonState>(
        listener: _onListenToTheEventWhenSaveStudent,
        child: BlocBuilder<LessonBloc, LessonState>(
          builder: (context, state) {
            final lesson = state.lessonSessionEntity;
            final isLoading = state.isLoading;
            final students = state.student;
            _filteredStudents = List.from(students);
            return Scaffold(
              appBar: const CustomAppbar(title: Text('Chi tiết lớp phụ trách')),
              body: SafeArea(
                child: RefreshIndicator(
                  onRefresh: () async {
                    _lessonBloc.add(LessonEvent.getDetailLesson(id: widget.classId));
                    _lessonBloc.add(LessonEvent.getAllStudent(
                      id: widget.classId,
                      status: null,
                      search: null,
                    ));
                    _searchController.clear();
                    await Future.delayed(const Duration(milliseconds: 500));
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 32.h,
                      children: [
                        CustomShimmer(
                          isLoading: lesson == null,
                          child: Column(
                            spacing: 12.h,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                spacing: 8.w,
                                children: [
                                  Icon(Icons.access_time, size: 20.sp),
                                  Expanded(
                                    child: Text(
                                      "${formatDate(lesson?.date ?? DateTime.now())} - ${formatLessonTime(lesson?.start ?? '')}-${formatLessonTime(lesson?.end ?? '')}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Mã lớp: ${lesson?.classroom?.code ?? 'Chưa có'} - ${lesson?.classroom?.maxStudents ?? 'Chưa có'} Học sinh',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(fontWeight: FontWeight.w600),
                                      softWrap: true,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // SEARCH BAR
                        Column(
                          spacing: 16.h,
                          children: [
                            CustomSearchBar(
                              controller: _searchController,
                              hintText: 'Tìm kiếm học sinh',
                            ),
                            if (isLoading)
                              Padding(
                                padding: EdgeInsets.only(top: 30.h),
                                child: const Center(child: CircularProgressIndicator()),
                              )
                            else if (students.isEmpty)
                              const Center(child: Text("Chưa có học sinh"))
                            else
                              AttendanceTable(
                                students: _filteredStudents,
                                onAttendanceChanged: toggleAttendance,
                              )
                          ],
                        ),
                      ],
                    ),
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
      ),
    );
  }
  void _onListenToTheEventWhenSaveStudent(BuildContext context, LessonState state) {
    final service = sl<MultiLoadingStateService>();
    final dialogBloc = sl<DialogObserverBloc>();
     if (state.failure != null) {
      service.fireError();
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) context.pop();
        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'điểm danh không thành công',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
    } else if (state.saveAttendanceSuccess) {
      if(context.mounted){
        if (dialogBloc.state.isDialogOpen) context.pop();
      }
      showAppDialog(
        context,
        title: 'Thông báo',
        content: 'điểm danh thành công',
        type: DialogType.ok,
        confirmText: 'Đồng ý',
      );
    }
  }

  void showLoading(BuildContext context, {String rivePath = 'assets/rive_animations/multi_loading_state.riv'}) {
    final service = sl<MultiLoadingStateService>();
    showAppLoading(
      context,
      riveAnimationPath: rivePath,
      onInit: service.init,
    );
  }
}
