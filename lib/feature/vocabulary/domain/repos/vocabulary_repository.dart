import 'dart:io';

import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class VocabularyRepository {
  Future<Either<Failure,List<HanziEntity>>> getAllVocabulary();
  Future<Either<Failure,List<HanziEntity>>> getDetailVocabulary();
  Future<Either<Failure,List<HanziEntity>>> addNewVocabulary({
    required File image,
    required String pinyin,
    required String liushuCategory,
    required String radical,
    required int strokeCount,
    required String meaning,
});
  Future<Either<Failure,List<HanziEntity>>> updateVocabulary({
    required int id,
    required File image,
    required String pinyin,
    required String liushuCategory,
    required String radical,
    required int strokeCount,
    required String meaning,
  });
}