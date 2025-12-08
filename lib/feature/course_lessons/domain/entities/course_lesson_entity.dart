
import '../../../vocabulary/domain/entities/hanzi_entity.dart';

class CourseLessonEntity {
  final int? id;
  final String? title;
  final int? teacherId;
  final List<HanziEntity>? vocabularies;

  CourseLessonEntity({
    this.id,
    this.title,
    this.teacherId,
    this.vocabularies,
  });
}
