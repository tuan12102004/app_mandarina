import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/entities/course_lesson_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../profile/domain/entities/profile_entity.dart';

class LessonList extends StatefulWidget {
  final List<CourseLessonEntity> lessons;
  final VoidCallback? onAddLesson;
  final Function(CourseLessonEntity lesson, int index)? onLessonTapped;
  final bool? showIconAndButton;
  final void Function(int index)? onRemoveLesson;
  final ProfileEntity? currentUser;

  const LessonList({
    super.key,
    required this.lessons,
     this.currentUser,
    this.onAddLesson,
    this.showIconAndButton = true,
    this.onLessonTapped,
    this.onRemoveLesson,
  });

  @override
  State<LessonList> createState() => _LessonListState();
}

class _LessonListState extends State<LessonList> {
  late List<CourseLessonEntity> _lessons;

  @override
  void initState() {
    super.initState();
    _lessons = widget.lessons;
  }

  @override
  void didUpdateWidget(covariant LessonList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lessons != widget.lessons) {
      setState(() {
        _lessons = widget.lessons;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return _lessons.isEmpty
        ? buildBtnAdd(context)
        : Column(
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _lessons.length,
          itemBuilder: (context, index) {
            final lesson = _lessons[index];
            return CustomAdaptiveButton(
              spaceBetween: true,
              height: 48.h,
              width: double.infinity,
              onPressed: () async {
                if (widget.onLessonTapped != null) {
                  widget.onLessonTapped!(lesson, index);
                }
                final updatedLesson = await context.pushNamed<CourseLessonEntity>(
                  'detail-lesson',
                  extra: {
                    'lesson': lesson,
                    'index': index,
                    'showSaveButton': widget.showIconAndButton,
                    'onRemoveLesson': widget.onRemoveLesson,
                    'currentUser': widget.currentUser,
                  },
                );
                if (updatedLesson != null) {
                  setState(() {
                    _lessons[index] = updatedLesson;
                  });
                }
              },
              text: lesson.title ?? '', // luôn lấy title mới nhất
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
        SizedBox(height: 16.h,),
        buildBtnAdd(context),
      ],
    );
  }

  Widget buildBtnAdd(BuildContext context) {
    if (widget.onAddLesson == null) return const SizedBox.shrink();
    return CustomAdaptiveTapEffect(
      onPressed: widget.onAddLesson!,
      text: "Thêm bài học",
      preffixWidget: Icon(
        Icons.add,
        color: Buttons.buttonsPlainLabel,
        size: 20.sp,
      ),
    );
  }
}
