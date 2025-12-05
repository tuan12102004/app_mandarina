// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teaching_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeachingSessionModel _$TeachingSessionModelFromJson(
        Map<String, dynamic> json) =>
    _TeachingSessionModel(
      id: (json['id'] as num?)?.toInt(),
      date: json['date'] as String?,
      start: json['start'] as String?,
      end: json['end'] as String?,
      status: json['status'] as String?,
      content: json['content'] as String?,
      studentQty: (json['student_qty'] as num?)?.toInt(),
      presentStudents: (json['present_students'] as num?)?.toInt(),
      absentStudents: (json['absent_students'] as num?)?.toInt(),
      classroom: json['classroom'] == null
          ? null
          : ClassroomModel.fromJson(json['classroom'] as Map<String, dynamic>),
      lessons: (json['lessons'] as List<dynamic>?)
          ?.map((e) => LessonModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      exerciseFile: json['exercise_file'] as String?,
      videoFile: json['video_file'] as String?,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$TeachingSessionModelToJson(
        _TeachingSessionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'start': instance.start,
      'end': instance.end,
      'status': instance.status,
      'content': instance.content,
      'student_qty': instance.studentQty,
      'present_students': instance.presentStudents,
      'absent_students': instance.absentStudents,
      'classroom': instance.classroom,
      'lessons': instance.lessons,
      'exercise_file': instance.exerciseFile,
      'video_file': instance.videoFile,
      'note': instance.note,
    };
