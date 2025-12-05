
import '../../../vocabulary/domain/entities/hanzi_entity.dart';

class CourseLessonEntity {
  final int? id;
  final String? title;
  final List<HanziEntity>? vocabularies;

  CourseLessonEntity({
    this.id,
    this.title,
    this.vocabularies,
  });
}
