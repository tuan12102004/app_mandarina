part of 'notification_bloc.dart';

@freezed 
sealed class NotificationEvent with _$NotificationEvent{
  factory NotificationEvent.resetNotificationFlags() = ResetNotificationFlags;
  factory NotificationEvent.deleteNotification({
    required int id
  }) = DeleteNotification;
  factory NotificationEvent.detailNotification({
    required int id
  }) = DetailNotification;

  factory NotificationEvent.updateReadAllNotification() = UpdateReadAllNotification;
}