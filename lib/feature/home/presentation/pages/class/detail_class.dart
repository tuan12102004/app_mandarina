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
import '../../../../../core/utils/util_methods.dart';
import '../../../../course_lessons/domain/entities/course_lesson_entity.dart';

class DetailClass extends StatefulWidget {
  const DetailClass({super.key, required this.classId});

  final int classId;

  @override
  State<DetailClass> createState() => _DetailClassState();
}

class _DetailClassState extends State<DetailClass> {
  final _noteNode = FocusNode();
  final _noteCon = TextEditingController();
  final _exerciseLinkCon = TextEditingController();
  final _videoLinkCon = TextEditingController();

  bool _isSaving = false;
  bool _isEditMode = true;
  bool _isUpdatedOnce = false;

  List<CourseLessonEntity> _lessons = [];
  LessonSessionEntity? _detailClass;

  final _formKey = GlobalKey<FormState>();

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
    _exerciseLinkCon.dispose();
    _videoLinkCon.dispose();
    super.dispose();
  }

//  /// Navigate & Edit lesson
//   void _navigateAndEditLesson(CourseLessonEntity lesson, int index) async {
//     final updatedLesson = await context.push<CourseLessonEntity>(
//       "/home/detail-lesson/edit-lesson",
//       extra: {"lesson": lesson, "index": index},
//     );
//     if (updatedLesson != null) {
//       setState(() => _lessons[index] = updatedLesson);
//     }
//   }

  /// Navigate & Add lesson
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

  void _updateEditModeFromData() {
    final hasData = _lessons.isNotEmpty ||
        _exerciseLinkCon.text.isNotEmpty ||
        _videoLinkCon.text.isNotEmpty ||
        _noteCon.text.isNotEmpty;

    setState(() {
      _isUpdatedOnce = hasData;
      _isEditMode = !hasData;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _lessonBloc,
      child: BlocListener<LessonBloc, LessonState>(
        listener: (context, state) {
          _onListenToTheEventWhenSave(context, state);

          if (state.lessonSessionEntity != null) {
            setState(() {
              _detailClass = state.lessonSessionEntity;
              _lessons = state.lessonSessionEntity!.lessons ?? _lessons;
              _exerciseLinkCon.text = state.lessonSessionEntity!.exerciseFile ??
                  _exerciseLinkCon.text;
              _videoLinkCon.text =
                  state.lessonSessionEntity!.videoFile ?? _videoLinkCon.text;
              _noteCon.text = state.lessonSessionEntity!.note ?? _noteCon.text;
              _updateEditModeFromData();
            });
          }
        },
        child: UnfocusWidget(
          child: Scaffold(
            appBar: CustomAppbar(
              title: const Text("Chi tiết lớp phụ trách"),
              actions: (_detailClass != null && _isUpdatedOnce)
                  ? [
                      Padding(
                        padding: EdgeInsets.only(right: 16.w),
                        child: GestureDetector(
                          onTap: () async {
                            final updatedLesson = await context.push<bool>(
                              '/home/detail-class/detail-class-edit',
                              extra: {'id': widget.classId},
                            );
                            if (updatedLesson == true) {
                              _lessonBloc.add(LessonEvent.getDetailLesson(
                                  id: widget.classId));
                            }
                          },
                          child: Icon(Icons.edit),
                        ),
                      )
                    ]
                  : [],
            ),
            body: SafeArea(
              child: BlocBuilder<LessonBloc, LessonState>(
                bloc: _lessonBloc,
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (_detailClass == null) {
                    return const Center(
                        child: Text("Không tìm thấy thông tin lớp"));
                  }

                  final classroom = _detailClass!.classroom;
                  final status = classroom != null
                      ? ClassStatusExt.fromApi(classroom.status ?? 'Chưa có')
                      : ClassStatus.notStarted;

                  return RefreshIndicator(
                    onRefresh: () async {
                      _lessonBloc
                          .add(LessonEvent.getDetailLesson(id: widget.classId));
                      await Future.delayed(const Duration(milliseconds: 500));
                    },
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 32.h),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            spacing: 32.h,
                            children: [
                              /// CLASS HEADER + IMAGE
                              Column(
                                spacing: 11.h,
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
                                    spacing: 7.5.h,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Mã lớp: ${classroom?.code ?? ""}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleLarge!
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.w600),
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
                                          Icon(Icons.people_alt_outlined,
                                              size: 20.sp),
                                          Text(
                                            '${_detailClass!.classroom?.maxStudents} học sinh',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyLarge,
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),

                              /// Lịch học
                              ScheduleCard(scheduleCard: _detailClass!),

                              /// Điểm danh
                              Column(
                                spacing: 16.h,
                                children: [
                                  const SectionHeader(
                                      title: "Điểm danh học sinh"),
                                  CustomAdaptiveButton(
                                    height: 48.h,
                                    width: double.infinity,
                                    spaceBetween: true,
                                    onPressed: () {
                                      context.push(
                                        '/home/detail-class/student-list',
                                        extra: {'id': _detailClass?.id ?? 0},
                                      );
                                    },
                                    text: "Danh sách học sinh",
                                    textColor: Texts.textsPrimary,
                                    backgroundColor:
                                        Backgrounds.backgroundsBrand,
                                    suffixWidget: Icon(Icons.arrow_forward_ios,
                                        size: 24.sp, color: Texts.textsPrimary),
                                  )
                                ],
                              ),

                              /// Danh sách từ vụng
                              Column(
                                spacing: 16.h,
                                children: [
                                  Column(
                                    spacing: 16.h,
                                    children: [
                                      const SectionHeader(
                                          title: "Danh sách từ vựng"),
                                      LessonList(
                                        showIconAndButton: _isUpdatedOnce,
                                        lessons: _lessons,
                                        onAddLesson: _isEditMode
                                            ? _navigateAndAddLesson
                                            : null,
                                        onRemoveLesson: (index) {
                                          setState(() {
                                            _lessons.removeAt(index);
                                          });
                                        },
                                      ),
                                    ],
                                  ),

                                  /// Nội dung buổi học
                                  Column(
                                    spacing: 12.h,
                                    children: [
                                      const SectionHeader(
                                          title: "Nội dung buổi học"),
                                      _buildLinkField(_exerciseLinkCon,
                                          "Nhập link tài liệu",
                                        showDriveButton: true,
                                      ),
                                    ],
                                  ),

                                  /// Video
                                  Column(
                                    spacing: 12.h,
                                    children: [
                                      const SectionHeader(title: "Video"),
                                      _buildLinkField(
                                          _videoLinkCon, "Nhập link video",  showDriveButton: true,
                                      ),
                                    ],
                                  ),

                                  /// Ghi chú
                                  Column(
                                    spacing: 12.h,
                                    children: [
                                      const SectionHeader(title: "Ghi chú"),
                                      CustomInputField(
                                        enabled: _isEditMode,
                                        focusNode: _noteNode,
                                        controller: _noteCon,
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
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
                              CustomAdaptiveButton(
                                width: 361.w,
                                text: _isUpdatedOnce
                                    ? "Hoàn thành buổi học"
                                    : "Lưu",
                                onPressed: _isUpdatedOnce
                                    ? () async {
                                        showLoading(context);
                                        _lessonBloc.add(
                                          LessonEvent.updateClassStatus(
                                            lessonId: widget.classId,
                                            status: 'completed',
                                          ),
                                        );
                                        _lessonBloc.stream
                                            .listen((state) async {
                                          if (state.updateClassStatusSuccess) {
                                            Navigator.of(context).pop();
                                            await showAppDialog(
                                              context,
                                              title: 'Thông báo',
                                              content:
                                                  'Cập nhật buổi học thành công',
                                              type: DialogType.ok,
                                              confirmText: 'Đồng ý',
                                              onConfirm: () {
                                                context.pop(true);
                                              },
                                            );
                                          } else if (state.failure != null) {
                                            Navigator.of(context).pop();
                                            showAppDialog(
                                              context,
                                              title: 'Thông báo',
                                              content:
                                                  'Không thể cập nhật buổi học',
                                              type: DialogType.ok,
                                              confirmText: 'Đồng ý',
                                            );
                                          }
                                        });
                                      }
                                    : () {
                                        if (_lessons.isEmpty) {
                                          showAppSnackbar(
                                            context,
                                            content: 'Vui lòng chọn bài học',
                                            snackbarType: SnackbarType.error,
                                          );
                                          return;
                                        }
                                        if (_formKey.currentState!.validate()) {
                                          showLoading(context);
                                          _lessonBloc
                                              .add(LessonEvent.updateLesson(
                                            lessonId: widget.classId,
                                            exerciseFileName:
                                                _exerciseLinkCon.text.isEmpty
                                                    ? null
                                                    : _exerciseLinkCon.text,
                                            videoFileName:
                                                _videoLinkCon.text.isEmpty
                                                    ? null
                                                    : _videoLinkCon.text,
                                            note: _noteCon.text.isEmpty
                                                ? null
                                                : _noteCon.text,
                                            lessonIds: _lessons,
                                          ));
                                        }
                                      },
                              )
                            ],
                          ),
                        ),
                      ),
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

  Widget _buildLinkField(
    TextEditingController controller,
    String hint, {
    bool showDriveButton = false,
  }) {
    return GestureDetector(
      onTap: !_isEditMode && controller.text.isNotEmpty
          ? () {
              final uri = Uri.tryParse(controller.text);
              if (uri != null) launchURL(context, uri);
            }
          : null,
      child: AbsorbPointer(
        absorbing: !_isEditMode,
        child: CustomInputField(
          enabled: _isEditMode,
          controller: controller,
          textInputAction: TextInputAction.next,
          keyboardType: TextInputType.url,
          hintText: hint,
          maxLines: null,
          suffixIcon: showDriveButton && _isEditMode
              ? GestureDetector(
                  onTap: () => openGoogleDriveHome(context),
                  child: Icon(
                    Icons.link,
                    color: Buttons.buttonsPrimaryFill,
                    size: 24.sp,
                  ),
                )
              : null,
          validator: (value) {
            if (value == null || value.isEmpty)
              return 'Vui lòng nhập link bài học';
            final urlPattern = r'^(http|https):\/\/[^\s]+$';
            final result =
                RegExp(urlPattern, caseSensitive: false).hasMatch(value);
            return result ? null : 'Link không hợp lệ';
          },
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
    } else if (state.updateClassSuccess || state.updateClassStatusSuccess) {
      service.fireCheck();
      setState(() {
        _isSaving = false;
        _updateEditModeFromData();
      });

      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) context.pop();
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
