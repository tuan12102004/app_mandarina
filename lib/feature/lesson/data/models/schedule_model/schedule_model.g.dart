// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduleModel _$ScheduleModelFromJson(Map<String, dynamic> json) =>
    _ScheduleModel(
      id: (json['id'] as num?)?.toInt(),
      weekDay: (json['weekDay'] as num?)?.toInt(),
      start: json['start'] as String?,
      end: json['end'] as String?,
    );

Map<String, dynamic> _$ScheduleModelToJson(_ScheduleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'weekDay': instance.weekDay,
      'start': instance.start,
      'end': instance.end,
    };
