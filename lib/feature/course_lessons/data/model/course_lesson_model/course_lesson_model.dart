import 'package:app_madarin_3081_staff/feature/vocabulary/data/models/hanzi_model/hanzi_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/course_lesson_entity.dart';

part 'course_lesson_model.freezed.dart';
part 'course_lesson_model.g.dart';

@freezed
sealed class CourseLessonModel with _$CourseLessonModel {
  const factory CourseLessonModel({
    int? id,
    String? title,
    @JsonKey(name: 'teacher_id') int? teacherId,
    List<HanziModel>? vocabularies,
  }) = _CourseLessonModel;

  factory CourseLessonModel.fromJson(Map<String, dynamic> json) =>
      _$CourseLessonModelFromJson(json);
}
extension CourseLessonModelX on CourseLessonModel {
  CourseLessonEntity get toEntity {
    return CourseLessonEntity(
      id: id,
      title: title,
      teacherId: teacherId,
      vocabularies: vocabularies?.map((v) => v.toEntity).toList(),
    );
  }
}