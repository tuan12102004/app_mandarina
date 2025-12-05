import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../lesson/domain/entities/lesson_session_entity.dart';

class HorizontalCard extends StatelessWidget {
  final LessonSessionEntity todayClassCard;
  final VoidCallback onPressed;

  const HorizontalCard(
      {super.key, required this.todayClassCard, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      elevation: 0,
      color: ColorRamp.coralRed50,
      child: HorizontalCardItem(
        todayClassItem: todayClassCard,
        onPressed: onPressed,
      ),
    );
  }
}
