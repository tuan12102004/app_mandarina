import 'package:app_madarin_3081_staff/feature/lesson/data/models/dashboard_pending_model/dashboard_pending_model.dart';
import 'package:app_madarin_3081_staff/feature/lesson/data/models/lesson_session_model/lesson_session_model.dart';
import 'package:dio/dio.dart';

import '../../../../common/enums/dio_method.dart';
import '../../../../common/models/api_res/api_res_model.dart';
import '../../../../core/constants/api_consts.dart';
import '../../../../core/errors/server_exception.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/lesson_entity.dart';
import '../models/attendance_student_model/attendance_student_model.dart';

abstract interface class LessonRemoteDatasource {
  Future<List<LessonSessionModel>> getAllClassMyDate({String? date}) ;
  Future<List<AttendanceStudentModel>> getAllStudent({
    required int id,
    String? search,
    String? status,
  });

  Future<bool> saveAttendance({
    required int id,
    required List<AttendanceStudentModel> students,
  });
  Future<bool> updateMyClass({
    required int? lessonId,
    required String? exerciseFileName,
    required String? videoFileName,
    required String? note,
    required List<LessonEntity>? lessonIds,
  });

  Future<LessonSessionModel> getDetailLesson({
    required int id,
  });

  Future<DashboardPendingModel> getWeeklyClassroomStats();

  Future<bool> updateClassStatus({required int lessonId, required String status});

}

class LessonRemoteDatasourceImpl implements LessonRemoteDatasource {
  final DioClient dioClient;

  LessonRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<bool> updateMyClass({
    required int? lessonId,
    required String? exerciseFileName,
    required String? videoFileName,
    required String? note,
    required List<LessonEntity>? lessonIds,
  }) async {
    try {
      final formData = FormData();

      formData.fields.add(MapEntry('id', lessonId.toString()));

      if (exerciseFileName?.isNotEmpty == true) {
        formData.fields.add(MapEntry('exercise_file', exerciseFileName!));
      }

      if (videoFileName?.isNotEmpty == true) {
        formData.fields.add(MapEntry('video_file', videoFileName!));
      }
      if (note != null) {
        formData.fields.add(MapEntry('note', note));
      }
      if (lessonIds != null) {
        for (final lesson in lessonIds) {
          formData.fields.add(MapEntry('lesson_ids[]', lesson.id.toString()));
        }
      }
      final res = await dioClient.request(
        ApiConsts.updateLesson,
        DioMethod.post,
        data: formData,
      );
      if (res.statusCode != 200) {
        throw ServerException(
          err: 'Lỗi ${res.data?['message'] ?? 'Không xác định'}',
        );
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<LessonSessionModel> getDetailLesson({required int id}) async {
    try {
      final res = await dioClient.request(
        "${ApiConsts.getDetailAndStudentAndUpdateLessons}/$id",
        DioMethod.get,
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '');
      }
      final dataParser = ApiResModel<LessonSessionModel>.fromJson(
        res.data,
            (rawJson) =>
            LessonSessionModel.fromJson(rawJson as Map<String, dynamic>),
      );
      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw (ServerException(err: e.toString()));
    }
  }

  @override
  Future<DashboardPendingModel> getWeeklyClassroomStats() async {
    try {
      final res = await dioClient.request(
        ApiConsts.getWeeklyClassroomStats,
        DioMethod.get,
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '');
      }
      final dataParser = ApiResModel<DashboardPendingModel>.fromJson(
        res.data,
            (rawJson) =>
            DashboardPendingModel.fromJson(rawJson as Map<String, dynamic>),
      );
      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw (ServerException(err: e.toString()));
    }
  }

  @override
  Future<List<LessonSessionModel>> getAllClassMyDate({String? date}) async {
    try {
      if (date != null && date.isNotEmpty) {
        final res = await dioClient.request(
          ApiConsts.getAllMyScheduleLessonCompleted,
          DioMethod.get,
          param: {'date': date},
        );

        if (res.statusCode != 200) {
          throw ServerException(err: '');
        }

        final parsed = ApiResModel<List<LessonSessionModel>>.fromJson(
          res.data,
              (json) =>
              (json as List)
                  .map((e) => LessonSessionModel.fromJson(e))
                  .toList(),
        );

        return parsed.data ?? [];
      }
      final resDate = await dioClient.request(
        ApiConsts.getMyTeachingDays,
        DioMethod.get,
      );

      final List<String> dates =
      List<String>.from(resDate.data['data'].reversed.take(10));

      const batchSize = 5;
      List<LessonSessionModel> allSessions = [];

      for (var i = 0; i < dates.length; i += batchSize) {
        final batch = dates.sublist(
          i,
          (i + batchSize > dates.length) ? dates.length : i + batchSize,
        );

        final results = await Future.wait(batch.map((d) async {
          final res = await dioClient.request(
            ApiConsts.getAllMyScheduleLessonCompleted,
            DioMethod.get,
            param: {'date': d},
          );

          final parsed = ApiResModel<List<LessonSessionModel>>.fromJson(
            res.data,
                (json) =>
                (json as List)
                    .map((e) => LessonSessionModel.fromJson(e))
                    .toList(),
          );

          return (parsed.data ?? <LessonSessionModel>[])
              .map((e) => e)
              .toList();
        }));

        // Gộp batch lại
        for (var list in results) {
          allSessions.addAll(list);
        }
      }

      return allSessions;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<List<AttendanceStudentModel>> getAllStudent({
    required int id,
    String? search,
    String? status,
  }) async {
    try {
      final res = await dioClient.request(
        '${ApiConsts.getDetailAndStudentAndUpdateLessons}/$id/attendance',
        DioMethod.get,
        param: {
          if (search != null) 'search': search,
          if (status != null) 'status': status,
        },
      );

      if (res.statusCode != 200) throw ServerException(
          err: 'Status code ${res.statusCode}');

      final data = res.data['data']['attendance'] as List;
      return data
          .map((json) =>
          AttendanceStudentModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<bool> saveAttendance({
    required int id,
    required List<AttendanceStudentModel> students
  }) async {
    try {
      final payload = students.map((s) =>
      {
        "student_id": s.id,
        "status": (s.isChecked ?? false) ? "present" : "not_start",
      }).toList();

      final res = await dioClient.request(
        '${ApiConsts.getDetailAndStudentAndUpdateLessons}/$id/attendance',
        DioMethod.patch,
        data: {"attendances": payload},
      );

      return res.statusCode == 200;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<bool> updateClassStatus(
      {required int lessonId, required String status}) async {
    try {
      final res = await dioClient.request(
        '${ApiConsts.getDetailAndStudentAndUpdateLessons}/$lessonId',
        DioMethod.patch,
        param: {
          "status": status},
      );

      return res.statusCode == 200;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }
}
