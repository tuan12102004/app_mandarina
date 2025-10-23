import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/enums/luc_thu.dart';

class VocabEntity {
  final int id;
  final String? pinyin;
  final String? meaning;
  final String? radical;
  final int? strokeCount;
  final LucThu? formationMethod;
  final String? characterImageUrl;

  VocabEntity({
    required this.id,
    required this.pinyin,
    required this.meaning,
    required this.radical,
    required this.strokeCount,
    required this.formationMethod,
    required this.characterImageUrl,
  });
}
