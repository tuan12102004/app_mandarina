import 'dart:ui';

import '../../../../../core/constants/app_colors.dart';

enum ClassStatus {
  notStarted,
  completed,
}

extension ClassStatusExt on ClassStatus {
  String get status {
    switch (this) {
      case ClassStatus.notStarted:
        return "Sắp diễn ra";
      case ClassStatus.completed:
        return "Đã hoàn thành";
    }
  }

  Color get statusColor {
    switch (this) {
      case ClassStatus.completed:
        return StateColors.stateColorsSuccess;
      case ClassStatus.notStarted:
        return StateColors.stateColorsInfo;
    }
  }

  static ClassStatus fromApi(String value) {
    switch (value) {
      case "completed":
        return ClassStatus.completed;
      case "not_started":
        return ClassStatus.notStarted;
      default:
        return ClassStatus.notStarted;
    }
  }
}
