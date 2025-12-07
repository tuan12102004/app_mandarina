import 'package:app_madarin_3081_staff/core/errors/failure.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/data/model/course_lesson_model/course_lesson_model.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/domain/entities/course_lesson_entity.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:dartz/dartz.dart';
import '../../../vocabulary/data/models/hanzi_model/hanzi_model.dart';
import '../../domain/repos/course_lessons_repository.dart';
import '../datasource/course_lesson_remote_datasource.dart';

class CourseLessonsRepositoryImpl implements CourseLessonsRepository {
  final CourseLessonRemoteDatasource courseLessonRemoteDatasource;

  CourseLessonsRepositoryImpl({required this.courseLessonRemoteDatasource});

  @override
  Future<Either<Failure, bool>> addNewCourseLesson({
    required String title,
    required List<HanziEntity> vocabularyIds,
  }) async {
    try {
      final List<HanziModel> models = vocabularyIds.map(HanziModel.fromEntity).toList();
      final result = await courseLessonRemoteDatasource.addNewCourseLesson(
        title: title,
        vocabularyIds: models,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CourseLessonEntity>>> getAllCourseLesson({required int limit, required int page}) async {
    try {
      final result = await courseLessonRemoteDatasource.getAllCourseLesson(
        limit: limit,
        page: page,
      );
      return Right(result.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CourseLessonEntity>> getDetailCourseLesson({required int id}) async {
    try {
      final result = await courseLessonRemoteDatasource.getDetailCourseLesson(id: id);
      return Right(result.toEntity);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateCourseLesson({
    required int id,
    required String title,
    required List<HanziEntity> vocabularyIds,
  }) async {
    try {
      final List<HanziModel> models = vocabularyIds.map(HanziModel.fromEntity).toList();
      final result = await courseLessonRemoteDatasource.updateCourseLesson(
        id: id,
        title: title,
        vocabularyIds: models,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}
