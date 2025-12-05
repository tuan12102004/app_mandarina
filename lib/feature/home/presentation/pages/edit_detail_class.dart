import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:app_madarin_3081_staff/feature/lesson/presentation/blocs/lesson_bloc.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../course_lessons/domain/entities/course_lesson_entity.dart';
import '../../../lesson/domain/entities/lesson_entity.dart';

class EditDetailClass extends StatefulWidget {
  const EditDetailClass({super.key, required this.classId});
  final int classId;

  @override
  State<EditDetailClass> createState() => _EditDetailClassState();
}

class _EditDetailClassState extends State<EditDetailClass> {
  final _noteNode = FocusNode();
  final _noteCon = TextEditingController();
  bool _isSaving = false;
  bool _isUpdatedOnce = false;

  final _exerciseLinkNode = FocusNode();
  final _videoLinkNode = FocusNode();

  final _exerciseLinkCon = TextEditingController();
  final _videoLinkCon = TextEditingController();

  List<LessonEntity> _lessons = [];
  LessonSessionEntity? _lessonSession;

  late final LessonBloc _lessonBloc;

  @override
  void initState() {
    super.initState();
    _lessonBloc = sl<LessonBloc>();
    _lessonBloc.add(LessonEvent.getDetailLesson(id: widget.classId));
  }

  @override
  void dispose() {
    _noteNode.dispose();
    _noteCon.dispose();

    _exerciseLinkNode.dispose();
    _exerciseLinkCon.dispose();

    _videoLinkNode.dispose();
    _videoLinkCon.dispose();

    super.dispose();
  }

  void _navigateAndEditLesson(LessonEntity lesson, int index) async {
    final updatedLesson = await context.push<LessonEntity>(
      "/edit-lesson",
      extra: {"lesson": lesson, "index": index},
    );
    if (updatedLesson != null) {
      setState(() {
        _lessons[index] = updatedLesson;
      });
    }
  }

  void _navigateAndAddLesson() async {
    final newLessons = await context.push<List<CourseLessonEntity>>(
      "/home/detail-class/add-list-lesson",
      extra: {
        "selectedLessons": _lessons
            .map((e) => CourseLessonEntity(
          id: e.id,
          title: e.title,
          vocabularies: const [],
        ))
            .toList(),
      },
    );

    if (newLessons != null) {
      setState(() {
        _lessons = newLessons.map((e) => LessonEntity(
          id: e.id,
          title: e.title,
        )).toList();
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _lessonBloc,
      child: BlocListener<LessonBloc, LessonState>(
        listener: _onListenToTheEventWhenSave,
        child: UnfocusWidget(
          child: Scaffold(
            appBar: CustomAppbar(
              title: const Text("Chỉnh sửa lớp học"),
            ),
            body: SafeArea(
              child: BlocBuilder<LessonBloc, LessonState>(
                bloc: _lessonBloc,
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.lessonSessionEntity == null) {
                    return const Center(child: Text("Không tìm thấy thông tin lớp"));
                  }

                  if (_lessonSession == null) {
                    _lessonSession = state.lessonSessionEntity;
                    _lessons = (_lessonSession!.lessons ?? []).toList();

                    _exerciseLinkCon.text = _lessonSession?.exerciseFile ?? "";
                    _videoLinkCon.text = _lessonSession?.videoFile ?? "";
                    _noteCon.text = _lessonSession?.note ?? "";
                  }

                  final classroom = _lessonSession!.classroom;
                  final status = classroom != null
                      ? ClassStatusExt.fromApi(classroom.status ?? 'Chưa có')
                      : ClassStatus.notStarted;

                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
                    child: Column(
                      spacing: 32.h,
                      children: [
                        // Class header + image
                        Column(
                          spacing: 16.h,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12.r),
                              child: classroom?.imageUrl != null
                                  ? CustomCachedImage(
                                imagePath: classroom!.imageUrl,
                                height: 211.h,
                                width: 361.w,
                                fit: BoxFit.cover,
                              )
                                  : Image.asset(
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
                                  spacing: 8.w,
                                  children: [
                                    Icon(Icons.people_alt_outlined, size: 20.sp),
                                    Text(
                                      '${_lessonSession!.classroom?.maxStudents} học sinh',
                                      style: Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ],
                                ),
                              ],
                            )
                          ],
                        ),

                        // Lịch học
                        ScheduleCard(scheduleCard: _lessonSession!),

                        // Điểm danh
                        Column(
                          spacing: 16.h,
                          children: [
                            const SectionHeader(title: "Điểm danh học sinh"),
                            CustomAdaptiveButton(
                              height: 48.h,
                              width: double.infinity,
                              spaceBetween: true,
                              onPressed: () {
                                context.push(
                                  '/home/detail-class/student-list',
                                  extra: {'id': _lessonSession?.id ?? 0},
                                );
                              },
                              text: "Danh sách học sinh",
                              textColor: Texts.textsPrimary,
                              backgroundColor: Backgrounds.backgroundsBrand,
                              suffixWidget: Icon(Icons.arrow_forward_ios,
                                  size: 24.sp, color: Texts.textsPrimary),
                            )
                          ],
                        ),

                        // Danh sách bài học
                        Column(
                          spacing: 16.h,
                          children: [
                            const SectionHeader(title: "Danh sách bài học"),
                            LessonList(
                              lessons: _lessons,
                              onLessonTapped: (lesson, index) =>
                                  _navigateAndEditLesson(lesson, index),
                              onAddLesson: _navigateAndAddLesson,
                            ),
                          ],
                        ),

                        // Nội dung buổi học
                        Column(
                          spacing: 12.h,
                          children: [
                            const SectionHeader(title: "Nội dung buổi học"),
                            CustomInputField(
                              focusNode: _exerciseLinkNode,
                              controller: _exerciseLinkCon,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.url,
                              hintText: "Nhập link tài liệu",
                              maxLines: null,
                            ),
                          ],
                        ),

                        // Video
                        Column(
                          spacing: 12.h,
                          children: [
                            const SectionHeader(title: "Video"),
                            CustomInputField(
                              focusNode: _videoLinkNode,
                              controller: _videoLinkCon,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.url,
                              hintText: "Nhập link video",
                              maxLines: null,
                            ),
                          ],
                        ),

                        // Ghi chú
                        Column(
                          spacing: 12.h,
                          children: [
                            const SectionHeader(title: "Ghi chú"),
                            CustomInputField(
                              focusNode: _noteNode,
                              controller: _noteCon,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.text,
                              hintText: "Ghi chú ở đây",
                              maxLines: null,
                            ),
                          ],
                        ),

                        CustomAdaptiveButton(
                          width: 361.w,
                          text:  "Lưu",
                          onPressed: () {
                            setState(() => _isSaving = true);
                            showLoading(context);
                            _lessonBloc.add(
                              LessonEvent.updateLesson(
                                lessonId: widget.classId,
                                exerciseFileName: _exerciseLinkCon.text.isNotEmpty
                                    ? _exerciseLinkCon.text
                                    : null,
                                videoFileName: _videoLinkCon.text.isNotEmpty
                                    ? _videoLinkCon.text
                                    : null,
                                note: _noteCon.text.isNotEmpty ? _noteCon.text : null,
                                lessonIds: _lessons,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenSave(BuildContext context, LessonState state) {
    final service = sl<MultiLoadingStateService>();
    final dialogBloc = sl<DialogObserverBloc>();

    if (state.failure != null || state.updateClassSuccess) {
      setState(() => _isSaving = false);
    }

    if (_isSaving) {
      showLoading(context);
    } else if (state.failure != null) {
      service.fireError();
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) context.pop();
        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'Không thể cập nhật buổi học',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
    } else if (state.updateClassSuccess) {
      setState(() {
        _isSaving = false;
        _isUpdatedOnce = true;
      });
      service.fireCheck();
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) context.pop();
        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'Lưu thành công',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
          onConfirm: () {
            context.pop(true);
          },
        );
      });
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
