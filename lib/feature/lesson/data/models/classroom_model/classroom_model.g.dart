// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classroom_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClassroomModel _$ClassroomModelFromJson(Map<String, dynamic> json) =>
    _ClassroomModel(
      id: (json['id'] as num?)?.toInt(),
      code: json['code'] as String?,
      name: json['name'] as String?,
      level: json['level'] as String?,
      linkMeet: json['link_meet'] as String?,
      imageUrl: json['image'] as String?,
      status: json['status'] as String?,
      maxStudents: json['max_students'] as String?,
      schedule: (json['schedule'] as List<dynamic>?)
          ?.map((e) => ScheduleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ClassroomModelToJson(_ClassroomModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'level': instance.level,
      'link_meet': instance.linkMeet,
      'image': instance.imageUrl,
      'status': instance.status,
      'max_students': instance.maxStudents,
      'schedule': instance.schedule,
    };
