import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationHeaderImage extends StatelessWidget {
  final String? image;

  const NotificationHeaderImage({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 376.h,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 85.h,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: image != null && image!.isNotEmpty
                ? Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6.r),
                child: CustomCachedImage(
                  imagePath: '${ApiConsts.imageUrl}$image',
                  height: 329.h,
                  width: 329.w,
                  fit: BoxFit.cover,
                ),
              ),
            )
                : _EmptyImage(),
          ),
        ],
      ),
    );
  }
}

class _EmptyImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 329.w,
        height: 329.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Icon(
          Icons.notifications_none,
          color: Colors.red,
          size: 200.sp,
        ),
      ),
    );
  }
}
