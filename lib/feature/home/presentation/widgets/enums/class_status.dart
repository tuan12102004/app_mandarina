import 'dart:ui';

import '../../../../../core/constants/app_colors.dart';

enum ClassStatus {
  notStarted,
  completed,
  cancelled,
}

extension ClassStatusExt on ClassStatus {
  String get status {
    switch (this) {
      case ClassStatus.notStarted:
        return "Sắp diễn ra";
      case ClassStatus.completed:
        return "Đã hoàn thành";
      case ClassStatus.cancelled:
        return "Đã hủy";
    }
  }

  Color get statusColor {
    switch (this) {
      case ClassStatus.completed:
        return StateColors.stateColorsSuccess;
      case ClassStatus.notStarted:
        return StateColors.stateColorsInfo;
      case ClassStatus.cancelled:
        return StateColors.stateColorsError;
    }
  }

  static ClassStatus fromApi(String value) {
    switch (value) {
      case "completed":
        return ClassStatus.completed;
      case "not_started":
        return ClassStatus.notStarted;
      case "cancelled":
        return ClassStatus.cancelled;
      default:
        return ClassStatus.notStarted;
    }
  }
}
