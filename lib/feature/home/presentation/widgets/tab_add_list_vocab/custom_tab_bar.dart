import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';

class CustomTabBar extends StatelessWidget {
  final TabController controller;

  const CustomTabBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => controller.animateTo(0),
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                final selected = controller.index == 0;
                return Container(
                  height: 28.h,
                  width: 179.w,
                  margin: EdgeInsets.only(left: 16.w),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.buttonsPrimaryFill : ElementFills.elementFillsTertiary,
                    borderRadius: selected ? BorderRadius.circular(8.r) : BorderRadius.circular(0.r),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Danh sách của bạn',
                    style: selected ? Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: Grayscale.grayscaleWhite
                    )
                        : Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: Texts.textsPrimary
                    ),
                  ));
              },
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => controller.animateTo(1),
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                final selected = controller.index == 1;
                return Container(
                  height: 28.h,
                  width: 179.w,
                  margin: EdgeInsets.only(right: 16.w),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.buttonsPrimaryFill : ElementFills.elementFillsTertiary,
                    borderRadius: selected ? BorderRadius.circular(8.r) : BorderRadius.circular(0.r),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Cộng đồng & Hệ Thống',
                    style: selected ? Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Grayscale.grayscaleWhite
                    )
                   : Theme.of(context).textTheme.titleSmall!.copyWith(
                    color: Texts.textsPrimary
                ),
                ));
              },
            ),
          ),
        ),
      ],
    );
  }
}
