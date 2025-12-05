// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hanzi_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HanziModel _$HanziModelFromJson(Map<String, dynamic> json) => _HanziModel(
      id: (json['id'] as num?)?.toInt(),
      image: json['image'] as String?,
      meaning: json['meaning'] as String?,
      strokeCount: (json['stroke_count'] as num?)?.toInt(),
      pinyin: json['pinyin'] as String?,
      radical: json['radical'] as String?,
      liushuCategory: json['liushu_category'] as String?,
      createdBy: json['created_by'] as String?,
    );

Map<String, dynamic> _$HanziModelToJson(_HanziModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'meaning': instance.meaning,
      'stroke_count': instance.strokeCount,
      'pinyin': instance.pinyin,
      'radical': instance.radical,
      'liushu_category': instance.liushuCategory,
      'created_by': instance.createdBy,
    };
