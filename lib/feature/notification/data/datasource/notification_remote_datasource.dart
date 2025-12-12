import 'package:dio/dio.dart';
import '../../../../common/enums/dio_method.dart';
import '../../../../common/models/api_res/api_res_model.dart';
import '../../../../core/constants/api_consts.dart';
import '../../../../core/errors/server_exception.dart';
import '../../../../core/network/dio_client.dart';
import '../models/notification_model.dart';

abstract interface class NotificationRemoteDatasource {
  // Get list notification
  Future<List<NotificationModel>> getNotifications ({
    required int page,
    required int limit,
  });

  // Delete one notification
  Future<bool> deleteNotification({required int id});
  
  // Update real all notification
  Future<bool> updateReadAllNotification();

  // Detail notification
  Future<NotificationModel> detailNotification({required int id});
}

class NotificationRemoteDatasourceImpl implements NotificationRemoteDatasource {
  final DioClient _dioClient;
  NotificationRemoteDatasourceImpl({required DioClient dioClient}) : _dioClient = dioClient;

  void _throwIfError(Response res){
    if(res.statusCode == 200){
      final errMsg = res.data['message'];
      throw ServerException(err: errMsg);
    }
  }

  // Get list notification
  @override
  Future<List<NotificationModel>> getNotifications({
    required int page,
    required int limit,
  }) async {
    try {
      final res = await _dioClient.request(
        ApiConsts.notificationList,
        DioMethod.get,
        param: {"limit": limit, "page": page},
      );


      if (res.statusCode != 200) {
        _throwIfError(res);
      }

      final dataParser = ApiResModel<List<NotificationModel>>.fromJson(
        res.data,
            (json) => (json as List)
            .map((e) => NotificationModel.fromJson(e))
            .toList(),
      );


      return dataParser.data ?? [];
    } catch (e) {
      rethrow;
    }
  }


  // Delete notification
  @override
  Future<bool> deleteNotification({required int id}) async {
    try{
      final res = await _dioClient.request(
        '${ApiConsts.notificationDelete}/$id',
        DioMethod.delete,
      );
      if(res.statusCode != 200){
        _throwIfError(res);
      }
      return true;
    } on ServerException {
      rethrow;
    } catch(e){
      throw ServerException(err: e.toString());
    }
  }

  // Update all read notification
  @override
  Future<bool> updateReadAllNotification() async {
    try {
      final res = await _dioClient.request(
          ApiConsts.notificationMarkAllRead,
        DioMethod.get
      );
      if(res.statusCode != 200){
        _throwIfError(res);
      }
      return true;
    } on ServerException {
      rethrow;
    } catch(e){
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<NotificationModel> detailNotification({required int id}) async {
    final res = await _dioClient.request(
      '${ApiConsts.notificationDetail}/$id',
      DioMethod.get,
    );

    if (res.statusCode != 200) {
      _throwIfError(res);
    }

    final dataParser = ApiResModel.fromJson(
      res.data,
          (json) => NotificationModel.fromJson(json as Map<String, dynamic>),
    );
    final notification = dataParser.data;
    if (notification == null) {
      throw ServerException(err: "Không có dữ liệu thông báo.");
    }
    return notification;
  }
}