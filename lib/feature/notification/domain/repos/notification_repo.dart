import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/notificatione_entity.dart';

abstract interface class NotificationRepo {
  // Get list notification
  Future<Either<Failure, List<NotificationEntity>>> getNotifications({
    required int page,
    required int limit,
  });

  // Delete notification
  Future<Either<Failure, bool>> deleteNotification({required int id});

  // Detail notification
  Future<Either<Failure, NotificationEntity>> detailNotification({
    required int id,
  });
  // Update read all notification
  Future<Either<Failure, bool>> updateReadAllNotification();
}
