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
}
