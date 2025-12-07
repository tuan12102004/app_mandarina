import 'dart:io';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../repos/vocabulary_repository.dart';

class AddNewVocabularyParams {
  final File image;
  final String pinyin;
  final String liushuCategory;
  final String radical;
  final int strokeCount;
  final String meaning;

  AddNewVocabularyParams({
    required this.image,
    required this.pinyin,
    required this.liushuCategory,
    required this.radical,
    required this.strokeCount,
    required this.meaning,
  });
}

class AddNewVocabularyUsecase
    implements Usecase<bool, AddNewVocabularyParams> {
  final VocabularyRepository vocabularyRepository;

  AddNewVocabularyUsecase({required this.vocabularyRepository});

  @override
  Future<Either<Failure, bool>> call(
      AddNewVocabularyParams param) async {
    return await vocabularyRepository.addNewVocabulary(
      image: param.image,
      pinyin: param.pinyin,
      liushuCategory: param.liushuCategory,
      radical: param.radical,
      strokeCount: param.strokeCount,
      meaning: param.meaning,
    );
  }
}
