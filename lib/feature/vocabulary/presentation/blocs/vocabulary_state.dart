part of 'vocabulary_bloc.dart';

@freezed
sealed class VocabularyState with _$VocabularyState {
  const factory VocabularyState({
    @Default(false) bool isLoading,
    @Default(false) bool success,
    HanziEntity? detailVocabulary,
    Failure? failure,
  }) = _VocabularyState;
}