// EditDetailClass.dart
import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/presentation/blocs/lesson_bloc.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/utils/util_methods.dart';
import '../../../../course_lessons/domain/entities/course_lesson_entity.dart';

class EditDetailClass extends StatefulWidget {
  const EditDetailClass({super.key, required this.classId});

  final int classId;

  @override
  State<EditDetailClass> createState() => _EditDetailClassState();
}

class _EditDetailClassState extends State<EditDetailClass> {
  final _noteNode = FocusNode();
  final _noteCon = TextEditingController();

  final _exerciseLinkNode = FocusNode();
  final _exerciseLinkCon = TextEditingController();

  final _videoLinkNode = FocusNode();
  final _videoLinkCon = TextEditingController();

  List<CourseLessonEntity> _lessons = [];
  bool _isSaving = false;

  late final LessonBloc _lessonBloc;

  final _formKey = GlobalKey<FormState>();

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
        _lessons = newLessons
            .map((e) => CourseLessonEntity(id: e.id, title: e.title))
            .toList();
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
            appBar: CustomAppbar(title: const Text("Chỉnh sửa lớp học")),
            body: SafeArea(
              child: BlocBuilder<LessonBloc, LessonState>(
                bloc: _lessonBloc,
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final lessonSession = state.lessonSessionEntity;
                  if (lessonSession == null) {
                    return const Center(child: Text("Không tìm thấy thông tin lớp"));
                  }

                  // Cập nhật _lessons và controllers lần đầu
                  if (_lessons.isEmpty) {
                    _lessons = lessonSession.lessons
                        ?.map((e) => CourseLessonEntity(id: e.id, title: e.title))
                        .toList() ??
                        [];
                    _exerciseLinkCon.text = lessonSession.exerciseFile ?? '';
                    _videoLinkCon.text = lessonSession.videoFile ?? '';
                    _noteCon.text = lessonSession.note ?? '';
                  }

                  final classroom = lessonSession.classroom;
                  final status = classroom != null
                      ? ClassStatusExt.fromApi(classroom.status ?? 'Chưa có')
                      : ClassStatus.notStarted;

                  return RefreshIndicator(
                    onRefresh: () async {
                      _lessonBloc.add(LessonEvent.getDetailLesson(id: widget.classId));
                      await Future.delayed(const Duration(milliseconds: 500));
                    },
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
                      child: Form(
                        key: _formKey,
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
                                    imagePath: classroom?.imageUrl!,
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
                                  spacing: 7.5.h,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      spacing: 3.5.w,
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
                                          '${classroom?.maxStudents ?? "0"} học sinh',
                                          style: Theme.of(context).textTheme.bodyLarge,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            // Lịch học
                            ScheduleCard(scheduleCard: lessonSession),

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
                                      extra: {'id': lessonSession.id},
                                    );
                                  },
                                  text: "Danh sách học sinh",
                                  textColor: Texts.textsPrimary,
                                  backgroundColor: Backgrounds.backgroundsBrand,
                                  suffixWidget: Icon(Icons.arrow_forward_ios,
                                      size: 24.sp, color: Texts.textsPrimary),
                                ),
                              ],
                            ),

                            // Danh sách bài học
                            Column(
                              spacing: 16.h,
                              children: [
                                Column(
                                  spacing: 16.h,
                                  children: [
                                    const SectionHeader(title: "Danh sách bài học"),
                                    LessonList(
                                      showIconAndButton: _isSaving,
                                      lessons: _lessons,
                                      onAddLesson: _navigateAndAddLesson,
                                      onRemoveLesson: (index) {
                                        setState(() {
                                          _lessons.removeAt(index);
                                        });
                                      },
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
                                      suffixIcon: GestureDetector(
                                        onTap: () => openGoogleDriveHome(context),
                                        child: Icon(Icons.link, color: Buttons.buttonsPrimaryFill, size: 24.sp,),
                                      ),
                                      validator: (value) {
                                        final urlPattern = r'^(http|https):\/\/[^\s]+$';
                                        final result = RegExp(urlPattern, caseSensitive: false)
                                            .hasMatch(value ?? '');
                                        return result ? null : 'Link không hợp lệ';
                                      },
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
                                      suffixIcon: GestureDetector(
                                        onTap: () => openGoogleDriveHome(context),
                                        child: Icon(Icons.link, color: Buttons.buttonsPrimaryFill, size: 24.sp,),
                                      ),
                                      validator: (value) {
                                        final urlPattern = r'^(http|https):\/\/[^\s]+$';
                                        final result = RegExp(urlPattern, caseSensitive: false)
                                            .hasMatch(value ?? '');
                                        return result ? null : 'Link không hợp lệ';
                                      },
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
                                      validator: (value) {
                                        if (value == null || value.trim().isEmpty) {
                                          return 'nhận xét lớp học hôm nay';
                                        }
                                        return null;
                                      },
                                      textInputAction: TextInputAction.next,
                                      keyboardType: TextInputType.text,
                                      hintText: "Ghi chú ở đây",
                                      maxLines: null,
                                      minLines: 3,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            // Nút lưu
                            CustomAdaptiveButton(
                              width: 361.w,
                              text: "Lưu",
                              onPressed: () {
                                if (_lessons.isEmpty) {
                                  showAppSnackbar(context,
                                      content: 'Vui lòng chọn bài học',
                                      snackbarType: SnackbarType.error);
                                  return;
                                }

                                if (_formKey.currentState!.validate()) {
                                  setState(() => _isSaving = true);
                                  showLoading(context);

                                  _lessonBloc.add(LessonEvent.updateLesson(
                                    lessonId: widget.classId,
                                    exerciseFileName: _exerciseLinkCon.text.isEmpty
                                        ? null
                                        : _exerciseLinkCon.text,
                                    videoFileName: _videoLinkCon.text.isEmpty
                                        ? null
                                        : _videoLinkCon.text,
                                    note: _noteCon.text.isEmpty ? null : _noteCon.text,
                                    lessonIds: _lessons,
                                  ));
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              )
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

    if (_isSaving) return;

    if (state.failure != null) {
      service.fireError();

      Future.delayed(const Duration(milliseconds: 500), () {
        if (!context.mounted) return;

        if (dialogBloc.state.isDialogOpen) {
          context.pop(); // đóng loading
        }

        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'Không thể cập nhật buổi học',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
      return;
    }

    if (state.updateClassSuccess) {
      service.fireCheck();

      Future.delayed(const Duration(milliseconds: 600), () {
        if (!context.mounted) return;

        if (dialogBloc.state.isDialogOpen) {
          context.pop(); // đóng loading
        }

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

  void showLoading(BuildContext context,
      {String rivePath = 'assets/rive_animations/multi_loading_state.riv'}) {
    final service = sl<MultiLoadingStateService>();
    showAppLoading(
      context,
      riveAnimationPath: rivePath,
      onInit: service.init,
    );
  }
}