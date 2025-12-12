// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettingModel _$SettingModelFromJson(Map<String, dynamic> json) =>
    _SettingModel(
      settingKey: json['setting_key'] as String?,
      settingName: json['setting_name'] as String?,
      plainValue: json['plain_value'] as String?,
    );

Map<String, dynamic> _$SettingModelToJson(_SettingModel instance) =>
    <String, dynamic>{
      'setting_key': instance.settingKey,
      'setting_name': instance.settingName,
      'plain_value': instance.plainValue,
    };
