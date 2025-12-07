import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';

class FilterButton extends StatelessWidget {
  final VoidCallback onTap;

  const FilterButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 34.h,
        width: 78.w,
        decoration: BoxDecoration(
          color: Buttons.buttonsPrimaryFill,
          borderRadius: BorderRadius.circular(40.r),
        ),
        child: Center(
          child: Row(
            spacing: 3.37.w,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.filter_alt, size: 20.sp, color: Buttons.buttonsPrimaryLabel,),
              Text(
                'Lọc',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Buttons.buttonsPrimaryLabel
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
