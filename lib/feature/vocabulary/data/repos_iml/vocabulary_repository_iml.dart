import 'dart:io';
import 'package:app_madarin_3081_staff/core/errors/failure.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/data/datasource/vocabulary_remote_datasource.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/data/models/hanzi_model/hanzi_model.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:dartz/dartz.dart';

import '../../domain/repos/vocabulary_repository.dart';

class VocabularyRepositoryIml implements VocabularyRepository {
  final VocabularyRemoteDatasource vocabularyRemoteDatasource;

  VocabularyRepositoryIml({required this.vocabularyRemoteDatasource});

  @override
  Future<Either<Failure, List<HanziEntity>>> getAllVocabulary({
    required int page,
    required int limit,
    required String? liushuCategory,
    required String? search,
    required int? strokeMin,
    required int? strokeMax,
  }) async {
    try {
      final result = await vocabularyRemoteDatasource.getAllVocabulary(
        page: page,
        limit: limit,
        liushuCategory: liushuCategory,
        search: search,
        strokeMin: strokeMin,
        strokeMax: strokeMax,
      );
      return Right(result.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<HanziEntity>>> getAllVocabularyMyTeacher({
    required int page,
    required int limit,
    required String? liushuCategory,
    required String? search,
    required int? strokeMin,
    required int? strokeMax,
  }) async {
    try {
      final result = await vocabularyRemoteDatasource.getAllVocabularyMyTeacher(
        page: page,
        limit: limit,
        liushuCategory: liushuCategory,
        search: search,
        strokeMin: strokeMin,
        strokeMax: strokeMax,
      );
      return Right(result.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, HanziEntity>> getDetailVocabulary({required int id}) async {
    try {
      final result = await vocabularyRemoteDatasource.getDetailVocabulary(id: id);
      return Right(result.toEntity);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> addNewVocabulary({
    required File image,
    required String pinyin,
    required String liushuCategory,
    required String radical,
    required int strokeCount,
    required String meaning,
  }) async {
    try {
      final result = await vocabularyRemoteDatasource.addNewVocabulary(
        image: image,
        pinyin: pinyin,
        liushuCategory: liushuCategory,
        radical: radical,
        strokeCount: strokeCount,
        meaning: meaning,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateVocabulary({
    required int id,
    File? image,
    String? pinyin,
    String? oldImage,
    String? liushuCategory,
    String? radical,
    int? strokeCount,
    String? meaning,
  }) async {
    try {
      final result = await vocabularyRemoteDatasource.updateVocabulary(
        id: id,
        oldImage: oldImage,
        image: image,
        pinyin: pinyin,
        liushuCategory: liushuCategory,
        radical: radical,
        strokeCount: strokeCount,
        meaning: meaning,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}
