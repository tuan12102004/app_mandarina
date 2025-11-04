import 'dart:ui';

import 'package:app_madarin_3081_staff/core/core_module.dart';

enum ClassStatus {
  upcoming,
  finished,
}

extension ClassStatusExt on ClassStatus {
  String get status {
    switch (this) {
      case ClassStatus.upcoming:
        return "Sắp diễn ra";
      case ClassStatus.finished:
        return 'Đã hoàn thành';
    }
  }

  Color get statusColor {
    switch (this) {
      case ClassStatus.finished:
        return StateColors.stateColorsSuccess;
      case ClassStatus.upcoming:
        return StateColors.stateColorsInfo;
    }
  }
}
