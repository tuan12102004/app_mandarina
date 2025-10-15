import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:intl/intl.dart';

extension NumExtenstion on num {
  // Format currency
  String get formatCurrency =>
      "${NumberFormat.currency(symbol: "", locale: "vi_VN").format(this).trim()}đ";

  // To gender
  Gender toGender() {
    switch (this) {
      case 1:
        return Gender.male;
      case 2:
        return Gender.felmale;
      default:
        return Gender.other;
    }
  }
}
