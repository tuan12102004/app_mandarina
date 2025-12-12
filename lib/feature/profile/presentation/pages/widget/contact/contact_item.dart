import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_colors.dart';

class ContactItem extends StatelessWidget {
  final Widget leadingIcon;
  final String title;
  final VoidCallback? onTap;

  const ContactItem({
    super.key,
    required this.leadingIcon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: ColorRamp.coralRed300,
        highlightColor: ColorRamp.coralRed300,
        child: Container(
          height: 57.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 1.w,
                color: Miscellaneous.miscellaneousGeneralsBorder
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 12.w,
                children: [
                  leadingIcon,
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium
                  ),
                ],
              ),
              Icon(
                Icons.arrow_outward,
                color: Colors.red,
                size: 24.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}



