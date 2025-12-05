import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/teaching_session_entity.dart';
import '../classroom_model/classroom_model.dart';
import '../lesson_model/lesson_model.dart';


part 'teaching_session_model.freezed.dart';
part 'teaching_session_model.g.dart';

@freezed
sealed class TeachingSessionModel with _$TeachingSessionModel {
  const factory TeachingSessionModel({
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
  }) = _TeachingSessionModel;

  factory TeachingSessionModel.fromJson(Map<String, dynamic> json) =>
      _$TeachingSessionModelFromJson(json);
}

extension TeachingSessionModelX on TeachingSessionModel {
  TeachingSessionEntity get toEntity => TeachingSessionEntity(
    id: id,
    date: date,
    start: start,
    end: end,
    status: status,
    content: content,
    studentQty: studentQty,
    presentStudents: presentStudents,
    absentStudents: absentStudents,
    classroom: classroom?.toEntity,
    lessons: lessons?.map((e) => e.toEntity).toList(),
    exerciseFile: exerciseFile,
    videoFile: videoFile,
    note: note,
  );
}
