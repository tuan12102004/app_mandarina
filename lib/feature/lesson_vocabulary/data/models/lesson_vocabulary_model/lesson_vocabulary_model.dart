import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../vocabulary/data/models/hanzi_model/hanzi_model.dart';
import '../../../domain/entities/lesson_vocabulary_entity.dart';

part 'lesson_vocabulary_model.freezed.dart';
part 'lesson_vocabulary_model.g.dart';

@freezed
sealed class LessonVocabularyModel with _$LessonVocabularyModel {
  const factory LessonVocabularyModel({
    int? id,
    String? title,
    List<HanziModel>? vocabularies,
  }) = _LessonVocabularyModel;

  factory LessonVocabularyModel.fromJson(Map<String, dynamic> json) =>
      _$LessonVocabularyModelFromJson(json);

}

extension LessonVocabularyModelX on LessonVocabularyModel {
  LessonVocabularyEntity get toEntity {
    return LessonVocabularyEntity(
      id: id,
      title: title,
      vocabularies: vocabularies?.map((e) => e.toEntity).toList() ?? [],
    );
  }
}
