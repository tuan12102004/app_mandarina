import 'dart:math';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/home_page/complete_class_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompleteClassCard extends StatelessWidget {
  final List<CompleteClassEntity> completeClasses;
  final int maxLength;
  const CompleteClassCard(
      {super.key, required this.completeClasses, required this.maxLength});

  @override
  Widget build(BuildContext context) {
    final displayCount = min(completeClasses.length, maxLength);

    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(
        height: 12.h,
      ),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: displayCount,
      itemBuilder: (context, index) {
        final item = completeClasses[index];

        return Card(
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            elevation: 0,
            color: ColorRamp.coralRed50,
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                child: SizedBox(
                  child: CompleteClassCardItem(
                    completeClassItem: item,
                  ),
                )));
      },
    );
  }
}
