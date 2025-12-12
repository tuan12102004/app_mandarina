import 'package:intl/intl.dart';

String formatDateTime(DateTime dateTime) {
  final localDateTime = dateTime.toLocal();
  return DateFormat('HH:mm, dd/MM/yyyy').format(localDateTime);
}

String formatDate(DateTime date) {
  final localDate = date.toLocal();
  return DateFormat('dd/MM/yyyy').format(localDate);
}

String formatDateEEEE(DateTime dateEEEE) {
  final localDateEEEE = dateEEEE.toLocal();
  return DateFormat('dd/MM/yyyy - EEEE', 'vi').format(localDateEEEE);
}

String formatTime(DateTime time) {
  final localTime = time.toLocal();
  return DateFormat('HH:mm').format(localTime);
}
String formatLessonTime(String timeStr) {
  final parts = timeStr.split(':');
  if (parts.length < 2) return "N/A";

  final now = DateTime.now();
  return formatTime(DateTime(
    now.year,
    now.month,
    now.day,
    int.parse(parts[0]),
    int.parse(parts[1]),
  ));
}
/// Chuyển từ String API sang DateTime
DateTime parseApiDateTime(String dateStr) {
  return DateTime.parse(dateStr).toLocal(); // convert sang local time
}

/// 1️⃣ Chỉ thứ + giờ: "Thứ hai, 03:28"
String formatDayAndTime(String dateStr) {
  final dateTime = parseApiDateTime(dateStr);
  return DateFormat('EEEE, HH:mm', 'vi').format(dateTime);
}

/// 2️⃣ Thứ + giờ + ngày: "Thứ hai, 09/12/2025 - 03:28"
String formatFullDateTime(String dateStr) {
  final dateTime = parseApiDateTime(dateStr);
  return DateFormat('HH:mm EEEE, dd/MM/yyyy', 'vi').format(dateTime);
}
