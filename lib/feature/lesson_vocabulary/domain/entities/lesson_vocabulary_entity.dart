import '../../../vocabulary/domain/entities/hanzi_entity.dart';

class LessonVocabularyEntity {
  final int? id;
  final String? title;
  final List<HanziEntity>? vocabularies;

  LessonVocabularyEntity({
    this.id,
    this.title,
    this.vocabularies,
  });
}
