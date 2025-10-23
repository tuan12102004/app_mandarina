import 'dart:math';

import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/home_domain_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HorizontalCard extends StatelessWidget {
  final List<TodayClassEntity> todayClasses;
  final int maxLength;
  const HorizontalCard(
      {super.key, required this.todayClasses, required this.maxLength});

  @override
  Widget build(BuildContext context) {
    final displayCount = min(todayClasses.length, maxLength);
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = screenWidth * 0.8;

    return PrototypeHeight(
      prototype: _todayClassPrototype(cardWidth),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: displayCount,
        itemBuilder: (context, index) {
          final item = todayClasses[index];

          return Card(
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 0,
              color: ColorRamp.coralRed50,
              child: SizedBox(
                width: cardWidth,
                child: HorizontalCardItem(
                  todayClassItem: item,
                ),
              ));
        },
        separatorBuilder: (context, index) => SizedBox(width: 16.w),
      ),
    );
  }

  // Prototype for height calculation
  Widget _todayClassPrototype(double cardWidth) {
    return SizedBox(
      width: cardWidth,
      child: HorizontalCardItem(
        todayClassItem: todayClasses.first,
      ),
    );
  }
}
