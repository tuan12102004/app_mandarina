// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_vocabulary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonVocabularyModel _$LessonVocabularyModelFromJson(
        Map<String, dynamic> json) =>
    _LessonVocabularyModel(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      vocabularies: (json['vocabularies'] as List<dynamic>?)
          ?.map((e) => HanziModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LessonVocabularyModelToJson(
        _LessonVocabularyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'vocabularies': instance.vocabularies,
    };
