import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/param/paginator_param.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/notificatione_entity.dart';
import '../repos/notification_repo.dart';

class GetNotificationsUsecase implements Usecase<List<NotificationEntity>, PaginatorParam<NoParam>>{
  final NotificationRepo _notificationRepo;
  GetNotificationsUsecase({
    required NotificationRepo notificationRepo
  }) : _notificationRepo = notificationRepo;

  @override
  Future<Either<Failure, List<NotificationEntity>>> call (PaginatorParam<NoParam> param) async{
    return await _notificationRepo.getNotifications(
      limit: param.limit,
      page: param.page,
    );
  }
}