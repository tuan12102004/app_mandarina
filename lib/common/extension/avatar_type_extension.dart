import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension AvatarTypeExtension on AvatarType {
  Size get getSizeByType {
    switch (this) {
      case AvatarType.small:
        return Size(20.w, 20.h);
      case AvatarType.medium:
        return Size(56.w, 56.h);
      case AvatarType.large:
        return Size(96.w, 96.h);
      case AvatarType.extraLarge:
        return Size(120.w, 120.h);
    }
  }
}
