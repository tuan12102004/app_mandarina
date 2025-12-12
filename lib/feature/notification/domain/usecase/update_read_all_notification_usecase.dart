import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repos/notification_repo.dart';

class UpdateReadAllNotificationUsecase implements Usecase<bool, NoParam>{
  final NotificationRepo _notificationRepo;
  UpdateReadAllNotificationUsecase({required NotificationRepo notificationRepo}) : _notificationRepo = notificationRepo;

  @override
  Future<Either<Failure, bool>> call(NoParam param) {
    return _notificationRepo.updateReadAllNotification();
  }
}