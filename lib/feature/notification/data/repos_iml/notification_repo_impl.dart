import 'package:app_madarin_3081_staff/feature/notification/data/models/notification_model.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/errors/server_exception.dart';
import '../../domain/entities/notificatione_entity.dart';
import '../../domain/repos/notification_repo.dart';
import '../datasource/notification_remote_datasource.dart';

class NotificationRepoImpl implements NotificationRepo {
  final NotificationRemoteDatasource _notificationRemoteDatasource;
  NotificationRepoImpl({
    required NotificationRemoteDatasource notificationRemoteDatasource,
  }) : _notificationRemoteDatasource = notificationRemoteDatasource;

  // Get list notification
  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications({
    required int page,
    required int limit,
  }) async {
    try {
      final notifications = await _notificationRemoteDatasource
          .getNotifications(limit: limit, page: page);
      final notificationEntities = List<NotificationEntity>.from(
        notifications.map((el) => el.toEntity),
      );
      return Right(notificationEntities);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  // Delete notification
  @override
  Future<Either<Failure, bool>> deleteNotification({required int id}) async {
    try {
      final result = await _notificationRemoteDatasource.deleteNotification(
        id: id,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  // Update read all notification
  @override
  Future<Either<Failure, bool>> updateReadAllNotification() async {
    try {
      final result =
          await _notificationRemoteDatasource.updateReadAllNotification();
      return Right(result);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, NotificationEntity>> detailNotification({
    required int id,
  }) async {
    try {
      final model = await _notificationRemoteDatasource.detailNotification(
        id: id,
      );
      return Right(model.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
