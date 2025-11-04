import 'package:app_madarin_3081_staff/feature/home/domain/entities/vocab_entity.dart';

class LessonEntity {
  final int id;
  final String? name;
  final List<VocabEntity>? vocabs;
  LessonEntity({
    required this.id,
    required this.name,
    this.vocabs = const [],
  });
}
