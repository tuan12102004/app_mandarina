import 'package:app_madarin_3081_staff/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> showLogoutDialog(
    BuildContext context, {
      required String content,
      required VoidCallback onConfirm,
    }) async {
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Container(
        width: 270.w,
        padding: EdgeInsets.only(top: 19.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                spacing: 15.h,
                children: [
                  Text(
                    content,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w600,
                      color: Texts.textsPrimary
                    )
                  ),
                  Container(
                    height: 0.3.h,
                    color: Separators.separatorsNonOpaque,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      height: 50.h,
                      alignment: Alignment.center,
                      child: Text(
                        'Hủy',
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w400,
                            color: Buttons.buttonsPlainLabel
                        )
                      ),
                    ),
                  ),
                ),
                // Divider dọc giữa 2 nút
                Container(
                  width: 0.3.w,
                  height: 44.h,
                  color: Separators.separatorsNonOpaque,
                ),
                // Nút Xác nhận
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      onConfirm();
                    },
                    child: Container(
                      height: 50.h,
                      alignment: Alignment.center,
                      child: Text(
                        'Đăng xuất',
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w600,
                            color: Buttons.buttonsPlainLabel
                        )
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
