import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/entities/course_lesson_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';


class LessonList extends StatelessWidget {
  final List<CourseLessonEntity> lessons;
  final VoidCallback? onAddLesson;
  final Function(CourseLessonEntity lesson, int index)? onLessonTapped;
  final bool? showIconAndButton;
  final void Function(int index)? onRemoveLesson;


  const LessonList({
    super.key,
    required this.lessons,
    this.onAddLesson,
    this.showIconAndButton = true,
    this.onLessonTapped, this.onRemoveLesson,
  });

  @override
  Widget build(BuildContext context) {
    return lessons.isEmpty
        ? buildBtnAdd(context)
        : Column(
            spacing: 16,
            children: [
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: lessons.length,
                itemBuilder: (context, index) {
                  final lesson = lessons[index];
                  return CustomAdaptiveButton(
                    spaceBetween: true,
                    height: 48.h,
                    width: double.infinity,
                    onPressed: () {
                      if (onLessonTapped != null) {
                        onLessonTapped!(lesson, index);
                      }
                      context.pushNamed(
                        'detail-lesson',
                        extra: {
                          'lesson': lesson,
                          'index': index,
                          'showSaveButton' : showIconAndButton,
                          'onRemoveLesson': onRemoveLesson
                        },
                      );
                    },
                    text: lesson.title,
                    textColor: Texts.textsPrimary,
                    backgroundColor: Backgrounds.backgroundsBrand,
                    suffixWidget: Icon(
                      Icons.arrow_forward_ios,
                      size: 24.sp,
                      color: Texts.textsPrimary,
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 16.h),
              ),
              buildBtnAdd(context),
            ],
          );
  }

  Widget buildBtnAdd(BuildContext context) {
    if (onAddLesson == null) return const SizedBox.shrink();
    return CustomAdaptiveTapEffect(
      onPressed: onAddLesson!,
      text: "Thêm bài học",
      preffixWidget: Icon(
        Icons.add,
        color: Buttons.buttonsPlainLabel,
        size: 20.sp,
      ),
    );
  }
}
