part of 'notification_bloc.dart';

@freezed
sealed class NotificationState with _$NotificationState{
  factory NotificationState({
    @Default(false) isLoading,
    @Default(false) isSuccess,
    Failure? failure,
    NotificationEntity? detailNotification,
    @Default(false) bool isDeleted,
    int? deletedId,
  }) = _NotificationState;
}
