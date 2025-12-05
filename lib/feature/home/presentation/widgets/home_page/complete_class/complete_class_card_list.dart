import 'dart:math';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/home_page/complete_class/complete_class_card.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompleteClassCardList extends StatelessWidget {
  final List<LessonSessionEntity> completeClassesList;
  final int? maxLength;
  final Function(LessonSessionEntity) onPressed;
  final ScrollPhysics scroll;

  const CompleteClassCardList(
      {super.key,
      required this.completeClassesList,
      required this.maxLength,
      required this.onPressed,
      required this.scroll});

  @override
  Widget build(BuildContext context) {
    final displayCount = min(
        completeClassesList.length, maxLength ?? completeClassesList.length);
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(
        height: 12.h,
      ),
      shrinkWrap: true,
      physics: scroll,
      itemCount: displayCount,
      itemBuilder: (context, index) {
        final item = completeClassesList[index];

        return CompleteClassCard(
          completeClassCard: item,
          onPressed: () => onPressed(item),
        );
      },
    );
  }
}
