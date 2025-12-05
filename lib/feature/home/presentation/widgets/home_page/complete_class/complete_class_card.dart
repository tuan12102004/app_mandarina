import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/home_page/complete_class/complete_class_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../lesson/domain/entities/lesson_session_entity.dart';

class CompleteClassCard extends StatelessWidget {
  final LessonSessionEntity completeClassCard;
  final VoidCallback onPressed;

  const CompleteClassCard({super.key, required this.completeClassCard, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        elevation: 0,
        color: ColorRamp.coralRed50,
        child: CompleteClassCardItem(
          completeClassItem: completeClassCard, onPressed: onPressed,
        ));
  }
}
