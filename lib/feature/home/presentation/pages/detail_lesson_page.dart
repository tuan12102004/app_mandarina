import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../common/widgets/custom_appbar.dart';
import '../../../../common/widgets/unfocus_widget.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../course_lessons/presentation/blocs/course_lesson_bloc.dart';
import '../widgets/detail_class/vocab_card_item.dart';


class DetailLessonPage extends StatefulWidget {
  final int lessonId;
  final bool showSaveButton;

  const DetailLessonPage({super.key, required this.lessonId, this.showSaveButton = true});

  @override
  State<DetailLessonPage> createState() => _DetailLessonPageState();
}

class _DetailLessonPageState extends State<DetailLessonPage> {
  late final CourseLessonBloc _courseLessonBloc;

  @override
  void initState() {
    super.initState();
    _courseLessonBloc = sl<CourseLessonBloc>();
    _courseLessonBloc.add(
        CourseLessonEvent.getDetailCourseLesson(id: widget.lessonId));
  }

  @override
  void dispose() {
    _courseLessonBloc.close();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _courseLessonBloc,
      child: UnfocusWidget(
        child: Scaffold(
          appBar: const CustomAppbar(
            title: Text('Chi tiết Bài học'),
          ),
          body: SafeArea(
            child: BlocBuilder<CourseLessonBloc, CourseLessonState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                final lesson = state.detailCourseLesson;
                if (lesson == null) {
                  return const Center(
                      child: Text('Không tìm thấy chi tiết bài học'));
                }

                return SingleChildScrollView(
                  padding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 24.h,
                    children: [
                      // Title bài học
                      Text(
                        lesson.title ?? '',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Texts.textsPrimary,
                            fontWeight: FontWeight.w600),
                      ),
                      // Danh sách từ vựng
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
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          bottomNavigationBar: widget.showSaveButton
              ? Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: CustomAdaptiveButton(
              onPressed: () {

              },
              width: double.infinity,
              text: "Lưu bài học",
            ),
          )
              : null,
        ),
      ),
    );
  }
}
