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
String removeDiacritics(String str) {
  const withDiacritics = 'ÀÁÂÃÄÅàáâãäåĂăĄąÈÉÊËèéêëÌÍÎÏìíîïÒÓÔÕÖØòóôõöøÙÚÛÜùúûüÝýÿÑñÇç';
  const withoutDiacritics = 'AAAAAAaaaaaaAaAaEEEEeeeeIIIIiiiiOOOOOOooooooUUUUuuuuYyyNnCc';

  for (int i = 0; i < withDiacritics.length; i++) {
    str = str.replaceAll(withDiacritics[i], withoutDiacritics[i]);
  }
  return str;
}