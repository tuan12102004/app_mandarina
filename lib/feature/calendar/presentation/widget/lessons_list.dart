import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'class_card_item/class_card_item.dart';

class LessonsList extends StatelessWidget {
  final List lessons;
  final Function(dynamic lesson) onLessonTap;

  const LessonsList({super.key, required this.lessons, required this.onLessonTap});

  @override
  Widget build(BuildContext context) {
    if (lessons.isEmpty) return const Center(child: Text("Không có lớp học"));

    return ListView.builder(
      itemCount: lessons.length,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final lesson = lessons[index];
        return Container(
          margin: EdgeInsets.only(bottom: 16.h),
          child: ClassCardItem(
            classItem: lesson,
            onPressed: () => onLessonTap(lesson),
          ),
        );
      },
    );
  }
}
