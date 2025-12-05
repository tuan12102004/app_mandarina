import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/custom_shimmer.dart';
import '../../../../lesson/domain/entities/lesson_session_entity.dart';
import '../home_page/complete_class/complete_class_card_list.dart';

class CompletedClassesWidget extends StatelessWidget {
  final bool isLoading;
  final List<LessonSessionEntity> completedClasses;

  const CompletedClassesWidget({
    super.key,
    required this.isLoading,
    required this.completedClasses,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(
        child: Column(
          spacing: 12.h,
          children: [
            CustomShimmer(
              isLoading: true,
              child: Container(
                width: 361,
                height: 130,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            CustomShimmer(
              isLoading: true,
              child: Container(
                width: 361,
                height: 130,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (completedClasses.isEmpty) {
      return const Center(child: Text('Chưa có buổi đã dạy'));
    }

    return CompleteClassCardList(
      scroll: const NeverScrollableScrollPhysics(),
      completeClassesList: completedClasses,
      maxLength: 7,
      onPressed: (session) {
        context.push('/home/detail-class-completed', extra: {'id': session.id});
      },
    );
  }
}
