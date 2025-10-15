import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

extension SnackbarTypeExtension on SnackbarType {
  // Get primary color
  Color get primaryColor {
    switch (this) {
      case SnackbarType.success:
        return StateColors.stateColorsSuccess;
      case SnackbarType.error:
        return StateColors.stateColorsError;
      case SnackbarType.warning:
        return StateColors.stateColorsWarning;
      case SnackbarType.info:
        return StateColors.stateColorsInfo;
    }
  }

  // Get icon
  IconData get icon {
    switch (this) {
      case SnackbarType.success:
        return Icons.check_circle_outline;
      case SnackbarType.error:
        return Icons.error_outline;
      case SnackbarType.warning:
        return Icons.warning_outlined;
      case SnackbarType.info:
        return Icons.info_outline;
    }
  }
}
