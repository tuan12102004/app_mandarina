import 'package:app_madarin_3081_staff/feature/course_lessons/data/model/course_lesson_model/course_lesson_model.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../course_lessons/domain/entities/course_lesson_entity.dart';
import '../classroom_model/classroom_model.dart';

part 'lesson_session_model.freezed.dart';

part 'lesson_session_model.g.dart';

@freezed
sealed class LessonSessionModel with _$LessonSessionModel {
  const factory LessonSessionModel({
    int? id,
    String? date,
    String? start,
    String? end,
    String? status,
    String? content,
    @JsonKey(name: 'student_qty') int? studentQty,
    @JsonKey(name: 'present_students') int? presentStudents,
    @JsonKey(name: 'absent_students') int? absentStudents,
    ClassroomModel? classroom,
    List<CourseLessonModel>? lessons,
    @JsonKey(name: 'exercise_file') String? exerciseFile,
    @JsonKey(name: 'video_file') String? videoFile,
    String? note,
  }) = _LessonSessionModel;

  factory LessonSessionModel.fromJson(Map<String, dynamic> json) =>
      _$LessonSessionModelFromJson(json);
}

extension LessonSessionModelX on LessonSessionModel {
  LessonSessionEntity get toEntity {
    return LessonSessionEntity(
      id: id!,
      date: date != null ? DateTime.tryParse(date!) : null,
      start: start,
      end: end,
      status: status,
      content: content,
      studentQty: studentQty,
      presentStudents: presentStudents,
      absentStudents: absentStudents,
      classroom: classroom?.toEntity,
      lessons: lessons
          ?.map((e) => CourseLessonEntity(
                id: e.id,
                title: e.title,
              ))
          .toList(),
      exerciseFile: exerciseFile,
      videoFile: videoFile,
      note: note,
    );
  }
}
