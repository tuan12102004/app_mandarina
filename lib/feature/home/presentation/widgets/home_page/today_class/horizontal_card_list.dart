import 'dart:math';

import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../lesson/domain/entities/lesson_session_entity.dart';

class HorizontalCardList extends StatelessWidget {
  final List<LessonSessionEntity> todayClassesList;
  final int? maxLength;
  final Function(LessonSessionEntity) onPressed;
  final Axis scrollDirection;
  const HorizontalCardList(
      {super.key,
      required this.todayClassesList,
      required this.maxLength,
      required this.onPressed,
      this.scrollDirection = Axis.vertical});

  @override
  Widget build(BuildContext context) {
    final displayCount =
        min(todayClassesList.length, maxLength ?? todayClassesList.length);
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = screenWidth * 0.8;

    return PrototypeHeight(
      prototype: _todayClassPrototype(cardWidth),
      child: ListView.separated(
        scrollDirection: scrollDirection,
        itemCount: displayCount,
        itemBuilder: (context, index) {
          final item = todayClassesList[index];

          return SizedBox(
            width: cardWidth,
            child: HorizontalCard(
              todayClassCard: item,
              onPressed: () => onPressed(item),
            ),
          );
        },
        separatorBuilder: (context, index) => scrollDirection == Axis.vertical
            ? SizedBox(height: 12.h)
            : SizedBox(width: 16.w),
      ),
    );
  }

  // Prototype for height calculation
  Widget _todayClassPrototype(double cardWidth) {
    return SizedBox(
      width: cardWidth,
      child: HorizontalCardItem(
        todayClassItem: todayClassesList.first,
        onPressed: () => onPressed,
      ),
    );
  }
}
