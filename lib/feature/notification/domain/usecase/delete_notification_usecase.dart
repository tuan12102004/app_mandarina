import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repos/notification_repo.dart';

class DeleteNotificationUsecase implements Usecase<bool, DeleteNotificationParams>{
  final NotificationRepo _notificationRepo;
  DeleteNotificationUsecase({required NotificationRepo notificationRepo}) : _notificationRepo = notificationRepo;

  @override
  Future<Either<Failure,bool>> call (DeleteNotificationParams param) async {
    return await _notificationRepo.deleteNotification(id: param.id);
  }
}

class DeleteNotificationParams{
  final int id;
  DeleteNotificationParams({required this.id});
}