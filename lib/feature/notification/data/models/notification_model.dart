import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notificatione_entity.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
sealed class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    int? id,
    String? title,
    @JsonKey(name: 'short_message') String? shortMessage,
    String? message,
    String? image,
    String? status,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}
extension NotificationModelX on NotificationModel {
  NotificationEntity get toEntity => NotificationEntity(
    id: id,
    title: title,
    shortMessage: shortMessage,
    message: message,
    image: image,
    status: status,
    createdAt: createdAt,
  );
}