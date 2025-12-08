// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_lesson_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CourseLessonModel _$CourseLessonModelFromJson(Map<String, dynamic> json) =>
    _CourseLessonModel(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      teacherId: (json['teacher_id'] as num?)?.toInt(),
      vocabularies: (json['vocabularies'] as List<dynamic>?)
          ?.map((e) => HanziModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CourseLessonModelToJson(_CourseLessonModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'teacher_id': instance.teacherId,
      'vocabularies': instance.vocabularies,
    };
