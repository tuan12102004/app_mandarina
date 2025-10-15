import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension BoolExtension on bool {
  // Get iOS back icon
  Icon get getIOSBackIcon =>
      this
          ? Icon(
            Icons.arrow_back_ios,
            size: 22.sp,
            color: Texts.textsPrimary,
          )
          : Icon(Icons.arrow_back, size: 22.sp, color: Texts.textsPrimary);
}
