import 'dart:io';

import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class VocabularyRepository {
  Future<Either<Failure,List<HanziEntity>>> getAllVocabulary({
    required int page,
    required int limit,
    required String? liushuCategory,
    required String? search,
    required int? strokeMin,
    required int? strokeMax,
});
  Future<Either<Failure,List<HanziEntity>>> getAllVocabularyMyTeacher({
    required int page,
    required int limit,
    required String? liushuCategory,
    required String? search,
    required int? strokeMin,
    required int? strokeMax,
});
  Future<Either<Failure,HanziEntity>> getDetailVocabulary({required int id});
  Future<Either<Failure,bool>> addNewVocabulary({
    required File image,
    required String pinyin,
    required String liushuCategory,
    required String radical,
    required int strokeCount,
    required String meaning,
});
  Future<Either<Failure,bool>> updateVocabulary({
    required int id,
    required File? image,
    required String? oldImage,
    required String? pinyin,
    required String? liushuCategory,
    required String? radical,
    required int? strokeCount,
    required String? meaning,
  });
}