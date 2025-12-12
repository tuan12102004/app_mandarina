import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/notificatione_entity.dart';
import '../repos/notification_repo.dart';


class DetailNotificationUsecase implements Usecase<NotificationEntity, int>{
  final NotificationRepo _notificationRepo;
  DetailNotificationUsecase({required NotificationRepo notificationRepo}) : _notificationRepo = notificationRepo;
  @override
  Future<Either<Failure, NotificationEntity>> call(int param) {
    return _notificationRepo.detailNotification(id: param);
  }
}