import 'dart:io';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:dartz/dartz.dart';
import '../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../repos/vocabulary_repository.dart';

class UpdateVocabularyParams {
  final int id;
  final File? image;
  final String? oldImage;
  final String? pinyin;
  final String? liushuCategory;
  final String? radical;
  final int? strokeCount;
  final String? meaning;

  UpdateVocabularyParams({
    required this.id,
    this.image,
    this.oldImage,
    this.pinyin,
    this.liushuCategory,
    this.radical,
    this.strokeCount,
    this.meaning,
  });
}

class UpdateVocabularyUsecase implements Usecase<bool, UpdateVocabularyParams> {
  final VocabularyRepository vocabularyRepository;

  UpdateVocabularyUsecase({required this.vocabularyRepository});

  @override
  Future<Either<Failure, bool>> call(UpdateVocabularyParams param) async {
    return await vocabularyRepository.updateVocabulary(
      id: param.id,
      image: param.image,
      pinyin: param.pinyin,
      liushuCategory: param.liushuCategory,
      radical: param.radical,
      strokeCount: param.strokeCount,
      meaning: param.meaning,
      oldImage: param.oldImage,
    );
  }
}
