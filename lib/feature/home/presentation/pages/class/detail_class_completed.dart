import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/attendance_student_entity.dart';
import 'package:app_madarin_3081_staff/feature/lesson/presentation/blocs/lesson_bloc.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/attendance_dropdown/attendance_dropdown.dart';
import '../../widgets/detail_class/schedule_card.dart';
import '../../widgets/enums/class_status.dart';

class DetailClassCompleted extends StatefulWidget {
  final int classId;
  const DetailClassCompleted({super.key, required this.classId});

  @override
  State<DetailClassCompleted> createState() => _DetailClassCompletedState();
}

class _DetailClassCompletedState extends State<DetailClassCompleted> {
  late final LessonBloc _lessonBloc;
  AttendanceStudentEntity? selectedStudent;

  @override
  void initState() {
    super.initState();
    _lessonBloc = sl<LessonBloc>();

    // Load thông tin lớp
    _lessonBloc.add(LessonEvent.getDetailLesson(id: widget.classId));

    // Load danh sách học sinh
    _lessonBloc.add(LessonEvent.getAllStudent(
      id: widget.classId,
      search: null,
      status: null,
    ));
  }

  void _markStudentPresent(AttendanceStudentEntity student, int lessonId) {
    final updatedStudent = AttendanceStudentEntity(
      id: student.id,
      fullname: student.fullname,
      isChecked: true,
    );

    _lessonBloc.add(LessonEvent.saveAttendance(
      classId: lessonId,
      students: [updatedStudent],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _lessonBloc,
      child: BlocListener<LessonBloc, LessonState>(
        listener: (context, state) {
          if (state.saveAttendanceSuccess) {
            showAppSnackbar(
              context,
              content: "Điểm danh thành công!",
              snackbarType: SnackbarType.success,
            );
          }
          if (state.failure != null) {
            showAppDialog(
              context,
              title: "Lỗi",
              content: state.failure?.err ?? "Có lỗi xảy ra",
              type: DialogType.ok,
            );
          }
        },
        child: BlocBuilder<LessonBloc, LessonState>(
          builder: (context, state) {
            return UnfocusWidget(
              child: Scaffold(
                appBar: CustomAppbar(title: const Text("Chi tiết lớp dạy")),
                body: state.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _buildLessonContent(state),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLessonContent(LessonState state) {
    final lesson = state.lessonSessionEntity;
    if (lesson == null) {
      return const Center(child: Text("Không tìm thấy thông tin lớp"));
    }

    final classroom = lesson.classroom;
    final status = ClassStatusExt.fromApi(lesson.status ?? 'Chưa có');

    final students = state?.student ?? [];
    final presentStudents = students.where((s) => s.isChecked).toList();
    final absentStudents = students.where((s) => !s.isChecked).toList();

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
      child: Column(
        spacing: 32.h,
        children: [
          // Thông tin lớp
          Column(
            spacing: 16.h,
            children: [
              if (classroom?.imageUrl != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: CustomCachedImage(
                    imagePath: classroom!.imageUrl,
                    height: 211.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                )
              else
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(
                    Assets.images.detailImg.path,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Mã lớp: ${classroom?.code ?? ""}',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge!
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    status.status,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(
                      fontWeight: FontWeight.w600,
                      color: status.statusColor,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.people_alt_outlined, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    '${classroom?.maxStudents ?? 0} học sinh',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ],
          ),
          // ScheduleCard
          ScheduleCard(scheduleCard: lesson),
          // Điểm danh học sinh
          SizedBox(
            height: 400.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.h,
              children: [
                Text(
                  'Điểm danh học sinh',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge!
                      .copyWith(fontWeight: FontWeight.w600),
                ),
                AttendanceDropdown<AttendanceStudentEntity>(
                  showSuffixIcon: false,
                  backgroundColorButton: StateColors.stateColorsSuccess,
                  items: {for (var s in presentStudents) s: s.fullname},
                  hintText: 'Có mặt: ${presentStudents.length}',
                  onChanged: (student) => setState(() => selectedStudent = student),
                ),
                AttendanceDropdown<AttendanceStudentEntity>(
                  items: {for (var s in absentStudents) s: s.fullname},
                  hintText: 'Vắng mặt: ${absentStudents.length}',
                  onChanged: (student) => setState(() => selectedStudent = student),
                  trailingWidgetBuilder: (student, closeDropdown) => GestureDetector(
                    onTap: () {
                      closeDropdown();
                      showAppDialog(
                        context,
                        title: 'Điểm danh bù',
                        content: 'Điểm danh học sinh: ${student.fullname}',
                        confirmText: 'Đồng ý',
                        cancelText: 'Hủy',
                        onConfirm: () {
                          _markStudentPresent(student, lesson.id ?? 0);
                          closeDropdown();
                        },
                      );
                    },
                    child: Container(
                      height: 30.h,
                      width: 30.w,
                      decoration: BoxDecoration(
                        color: Buttons.buttonsPrimaryFill,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Icon(Icons.remove, color: Colors.white, size: 16.sp),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
