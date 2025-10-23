enum LucThu {
  tuongHinh,
  chiSu,
  hoiY,
  hinhThanh,
  chuyenChu,
  giaTa,
}

extension LucThuExtension on LucThu {
  String get displayName {
    switch (this) {
      case LucThu.tuongHinh:
        return 'Tượng hình';
      case LucThu.chiSu:
        return 'Chỉ sự';
      case LucThu.hoiY:
        return 'Hội ý';
      case LucThu.hinhThanh:
        return 'Hình thanh';
      case LucThu.chuyenChu:
        return 'Chuyển chú';
      case LucThu.giaTa:
        return 'Giả tá';
    }
  }
}
