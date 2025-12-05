import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/hanzi_entity.dart';

part 'hanzi_model.freezed.dart';

part 'hanzi_model.g.dart';

@freezed
sealed class HanziModel with _$HanziModel {
  const factory HanziModel({
    int? id,
    String? image,
    String? meaning,
    @JsonKey(name: 'stroke_count') int? strokeCount,
    String? pinyin,
    String? radical,
    @JsonKey(name: 'liushu_category') String? liushuCategory,
    @JsonKey(name: 'created_by') String? createdBy,
  }) = _HanziModel;

  factory HanziModel.fromJson(Map<String, dynamic> json) =>
      _$HanziModelFromJson(json);

  factory HanziModel.fromEntity(HanziEntity entity) {
    return HanziModel(
      id: entity.id,
      image: entity.image,
      meaning: entity.meaning,
      strokeCount: entity.strokeCount,
      pinyin: entity.pinyin,
      radical: entity.radical,
      liushuCategory: entity.liushuCategory,
      createdBy: entity.createdBy,
    );
  }
}

extension HanziModelX on HanziModel {
  HanziEntity get toEntity {
    return HanziEntity(
      id: id,
      image: image,
      meaning: meaning,
      strokeCount: strokeCount,
      pinyin: pinyin,
      radical: radical,
      liushuCategory: liushuCategory,
      createdBy: createdBy,
    );
  }
}
