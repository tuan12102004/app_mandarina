import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/course_lessons/data/model/course_lesson_model/course_lesson_model.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/data/models/hanzi_model/hanzi_model.dart';
import 'package:dio/dio.dart';

import '../../../../common/enums/dio_method.dart';
import '../../../../common/models/api_res/api_res_model.dart';

abstract interface class CourseLessonRemoteDatasource {
  Future<List<CourseLessonModel>> getAllCourseLesson({
    required int page,
    required int limit,
});
  Future<bool> addNewCourseLesson({
    required String title,
    required List<HanziModel> vocabularyIds,
  });
  Future<bool> updateCourseLesson({
    required int id,
    required String title,
    required List<HanziModel> vocabularyIds,
  });
  Future<CourseLessonModel> getDetailCourseLesson({required int id});
}
class CourseLessonRemoteDatasourceIml implements CourseLessonRemoteDatasource{
  final DioClient dioClient;
  CourseLessonRemoteDatasourceIml({required this.dioClient});
  @override
  Future<bool> addNewCourseLesson({
    required String title,
    required List<HanziModel> vocabularyIds,
  }) async {
    try {
      final formData = FormData.fromMap({
        'title': title,
        'vocabulary_ids[]': vocabularyIds.map((e) => e.id).toList(),
      });

      final res = await dioClient.request(
        ApiConsts.addNewCourseLesson,
        DioMethod.post,
        data: formData,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '');
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
      );
    }
  }

  @override
  Future<List<CourseLessonModel>> getAllCourseLesson({required int limit, required int page}) async {
    try {
      final res = await dioClient.request(
        ApiConsts.getAllCourseLesson,
        DioMethod.get,
        param: {
          'limit' : limit,
          'page' : page,
        }
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '');
      }
      final dataParser = ApiResModel<List<CourseLessonModel>>.fromJson(
        res.data,
            (rawJson) => (rawJson as List<dynamic>)
            .map((e) => CourseLessonModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
      );
    }
  }

  @override
  Future<CourseLessonModel> getDetailCourseLesson({required int id}) async {
    try {
      final res = await dioClient.request(
        '${ApiConsts.getDetailCourseLesson}/$id',
        DioMethod.get,
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '');
      }
      final dataParser = ApiResModel<CourseLessonModel>.fromJson(
        res.data,
            (rawJson) => CourseLessonModel.fromJson(rawJson as Map<String, dynamic>)
        );
      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
      );
    }
  }

  @override
  Future<bool> updateCourseLesson({
    required int id,
    required String title,
    required List<HanziModel> vocabularyIds,
  }) async {
    try {
      final formData = FormData.fromMap({
        'id': id,
        'title': title,
        'vocabulary_ids[]': vocabularyIds.map((e) => e.id).toList(),
      });

      final res = await dioClient.request(
        ApiConsts.updateCourseLesson,
        DioMethod.post,
        data: formData,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '');
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
      );
    }
  }
}