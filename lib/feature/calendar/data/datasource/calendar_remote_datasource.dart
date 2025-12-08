import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/lesson/data/models/lesson_session_model/lesson_session_model.dart';

abstract interface class CalendarRemoteDatasource {
  Future<List<LessonSessionModel>> getAllScheduleOnMonth({
    required String fromDate,
    required String toDate,
  });

  Future<List<LessonSessionModel>> getScheduleByDate({
    required String date,
    required String status,
  });
}

class CalendarRemoteDatasourceIml implements CalendarRemoteDatasource {
  final DioClient dioClient;

  CalendarRemoteDatasourceIml({required this.dioClient});

  @override
  Future<List<LessonSessionModel>> getAllScheduleOnMonth({
    required String fromDate,
    required String toDate,
  }) async {
    try {
      // 1️⃣ Lấy danh sách ngày trong tháng
      final dayResponse = await dioClient.request(
        ApiConsts.getAllDayOnMonth,
        DioMethod.get,
        param: {'from_date': fromDate, 'to_date': toDate},
      );

      if (dayResponse.statusCode != 200) {
        throw ServerException(
          err: 'Lỗi ${dayResponse.data?['message'] ?? 'Không xác định'}',
        );
      }

      final List<String> dayList = List<String>.from(dayResponse.data?['data'] ?? []);
      if (dayList.isEmpty) return [];

      print("Found ${dayList.length} days: $dayList");

      List<LessonSessionModel> allLessons = [];
      const batchSize = 5; // số ngày fetch cùng lúc

      // 2️⃣ Chia dayList thành batch
      for (var i = 0; i < dayList.length; i += batchSize) {
        final batch = dayList.sublist(i, (i + batchSize).clamp(0, dayList.length));

        // 3️⃣ Tạo list Future cho batch
        final futures = batch.map((day) async {
          try {
            final res = await dioClient.request(
              ApiConsts.getAllMyScheduleLesson,
              DioMethod.get,
              param: {'date': day, 'status': 'pending'},
            );

            if (res.statusCode != 200) {
              return <LessonSessionModel>[];
            }

            final lessons = (res.data?['data'] as List<dynamic>)
                .map((e) => LessonSessionModel.fromJson(e))
                .toList();

            print("Got ${lessons.length} lessons for $day");
            return lessons;
          } catch (e) {
            return <LessonSessionModel>[];
          }
        }).toList();

        final results = await Future.wait(futures);

        // 5️⃣ Gộp kết quả
        allLessons.addAll(results.expand((e) => e));
      }

      return allLessons;

    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }





  @override
  Future<List<LessonSessionModel>> getScheduleByDate({
    required String date,
    required String status,
  }) async {
    try {
      final res = await dioClient.request(
        ApiConsts.getAllMyScheduleLesson,
        DioMethod.get,
        param: {
          'date': date,
          'status': 'pending',
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(
          err: 'Lỗi ${res.data?['message'] ?? 'Không xác định'}',
        );
      }

      return (res.data?['data'] as List<dynamic>)
          .map((e) => LessonSessionModel.fromJson(e))
          .toList();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }
}
