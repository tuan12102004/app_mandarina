import 'package:app_madarin_3081_staff/feature/lesson/data/models/lesson_model/lesson_model.dart';
import 'package:app_madarin_3081_staff/feature/lesson/domain/entities/lesson_session_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/lesson_entity.dart';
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
    List<LessonModel>? lessons,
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
      id: id,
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
          ?.map((e) => LessonEntity(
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
