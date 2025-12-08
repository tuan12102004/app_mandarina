part of 'vocabulary_bloc.dart';

@freezed
class VocabularyEvent with _$VocabularyEvent {
  const factory VocabularyEvent.addNewVocabulary({
    required File image,
    required String pinyin,
    required String liushuCategory,
    required String radical,
    required int strokeCount,
    required String meaning,
  }) = AddNewVocabulary;

  const factory VocabularyEvent.updateVocabulary({
    required int id,
    File? image,
    String? oldImage,
    String? pinyin,
    String? liushuCategory,
    String? radical,
    int? strokeCount,
    String? meaning,
  }) = UpdateVocabulary;

  const factory VocabularyEvent.getDetailVocabulary({
    required int id,
  }) = GetDetailVocabulary;
}
