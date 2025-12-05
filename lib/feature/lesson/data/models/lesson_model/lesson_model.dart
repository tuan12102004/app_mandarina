import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/lesson_entity.dart';

part 'lesson_model.freezed.dart';
part 'lesson_model.g.dart';

@freezed
sealed class LessonModel with _$LessonModel {
  const factory LessonModel({
    int? id,
    String? title,
  }) = _LessonModel;

  factory LessonModel.fromJson(Map<String, dynamic> json) =>
      _$LessonModelFromJson(json);
}
extension LessonModelX on LessonModel {
  LessonEntity get toEntity {
    return LessonEntity(
      id: id,
      title: title,
    );
  }
}