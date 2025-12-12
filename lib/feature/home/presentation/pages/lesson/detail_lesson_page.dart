import 'package:app_madarin_3081_staff/feature/lesson/presentation/blocs/lesson_bloc.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/blocs/profile/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../common/enums/dialog_type.dart';
import '../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../common/widgets/custom_appbar.dart';
import '../../../../../common/widgets/unfocus_widget.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/utils/show_app_dialog.dart';
import '../../../../course_lessons/presentation/blocs/course_lesson_bloc.dart';
import '../../widgets/detail_class/vocab_card_item.dart';

class DetailLessonPage extends StatefulWidget {
  final int lessonId;
  final bool showButton;
  final bool changeButton;
  final int index;
  final void Function(int index)? onRemoveLesson;
  final void Function(int index)? onAddLesson;


  const DetailLessonPage({
    super.key,
    this.onRemoveLesson,
    required this.lessonId,
    this.showButton = true,
    required this.index,
    this.changeButton = false,
    this.onAddLesson,
  });

  @override
  State<DetailLessonPage> createState() => _DetailLessonPageState();
}

class _DetailLessonPageState extends State<DetailLessonPage> {
  late final CourseLessonBloc _courseLessonBloc;
  late final ProfileBloc _profileBloc;
  late final LessonBloc _lessonBloc;

  @override
  void initState() {
    super.initState();
    _courseLessonBloc = sl<CourseLessonBloc>();
    _profileBloc = sl<ProfileBloc>();

    _lessonBloc = sl<LessonBloc>();
    _lessonBloc.add(LessonEvent.getDetailLesson(id: widget.lessonId));
    _profileBloc.add(ProfileEvent.getProfile());
    _courseLessonBloc.add(
      CourseLessonEvent.getDetailCourseLesson(id: widget.lessonId),
    );
  }

  @override
  void dispose() {
    _courseLessonBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _courseLessonBloc),
        BlocProvider.value(value: _profileBloc),
      ],
      child: WillPopScope(
        onWillPop: () async {
          final lesson = _courseLessonBloc.state.detailCourseLesson;
          if (lesson != null) {
            context.pop(lesson);
          } else {
            context.pop();
          }
          return false;
        },
        child: UnfocusWidget(
          child: Scaffold(
            appBar: CustomAppbar(
              title: const Text('Chi tiết Bài học'),
              actions: [
                BlocBuilder<CourseLessonBloc, CourseLessonState>(
                  builder: (context, state) {
                    final lesson = state.detailCourseLesson;
                    if (lesson == null) return const SizedBox.shrink();

                    final profile = context.read<ProfileBloc>().state.profile;

                    final showEditButton =
                        !widget.showButton && profile != null && profile.id == lesson.teacherId;

                    if (!showEditButton) return const SizedBox.shrink();

                    return IconButton(
                      onPressed: () async {
                        final updatedLesson = await context.push<Map<String, dynamic>>(
                          '/home/detail-class/add-lesson',
                          extra: {
                            'title': lesson.title ?? '',
                            'vocabs': lesson.vocabularies ?? [],
                            'lessonId': widget.lessonId,
                            'changeButton': false,
                          },
                        );

                        if (!mounted || updatedLesson == null) return;
                        // Reload lesson sau khi chỉnh sửa xong
                        context.read<CourseLessonBloc>().add(
                          CourseLessonEvent.getDetailCourseLesson(id: widget.lessonId),
                        );
                      },
                      icon: Icon(
                        Icons.edit,
                        color: Buttons.buttonsPrimaryFill,
                        size: 22.sp,
                      ),
                    );
                  },
                )
              ],
            ),
            body: BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, profileState) {
                final profile = profileState.profile;
                if (profile == null) {
                  return const Center(child: CircularProgressIndicator()); // hoặc Shimmer
                }

                // Khi profile đã có, render tiếp Lesson UI
                return BlocBuilder<CourseLessonBloc, CourseLessonState>(
                  builder: (context, state) {
                    if (state.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final lesson = state.detailCourseLesson;
                    if (lesson == null) {
                      return const Center(child: Text('Không tìm thấy chi tiết bài học'));
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        _courseLessonBloc.add(
                          CourseLessonEvent.getDetailCourseLesson(id: widget.lessonId),
                        );
                      },
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lesson.title ?? '',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: Texts.textsPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 24.h),
                            Text(
                              'Từ vựng',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            SizedBox(height: 12.h),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: lesson.vocabularies?.length ?? 0,
                              itemBuilder: (context, index) {
                                final vocab = lesson.vocabularies![index];
                                return Container(
                                  margin: EdgeInsets.only(bottom: 16.h),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Miscellaneous.miscellaneousBadgesFill,
                                      width: 0.5,
                                    ),
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                  child: VocabCardItem(vocabItem: vocab),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            bottomNavigationBar: BlocBuilder<CourseLessonBloc, CourseLessonState>(
              builder: (context, state) {
                if (state.detailCourseLesson == null) return const SizedBox.shrink();
        
                if (widget.changeButton) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                    child: CustomAdaptiveButton(
                      onPressed: () {
                        showAppDialog(
                          context,
                          title: 'Xác nhận',
                          content: 'Bạn có chắc chắn muốn chọn bài học này?',
                          type: DialogType.okCancel,
                          onConfirm: () {
                            widget.onAddLesson?.call(widget.index);
                            context.pop();
                          },
                        );
                      },
                      width: double.infinity,
                      text: 'Chọn bài học này',
                    ),
                  );
                } else if (!widget.showButton) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                    child: CustomAdaptiveButton(
                      backgroundColor: Buttons.buttonsSecondaryFill,
                      onPressed: () {
                        showAppDialog(
                          context,
                          title: 'Xác nhận',
                          content: 'Bạn có chắc chắn muốn bỏ bài học này?',
                          type: DialogType.okCancel,
                          onConfirm: () {
                            widget.onRemoveLesson?.call(widget.index);
                            context.pop();
                          },
                        );
                      },
                      width: double.infinity,
                      text: "Bỏ bài học này",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Buttons.buttonsSecondaryLabel,
                        fontSize: 17.w,
                      ),
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
