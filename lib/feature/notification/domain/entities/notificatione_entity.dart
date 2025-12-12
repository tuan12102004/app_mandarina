class NotificationEntity {
  final int? id;
  final String? title;
  final String? shortMessage;
  final String? message;
  final String? image;
  final String? status;
  final String? createdAt;

  NotificationEntity({
    this.id,
    this.title,
    this.shortMessage,
    this.message,
    this.image,
    this.status,
    this.createdAt,
  });

  NotificationEntity copyWith({
    int? id,
    String? title,
    String? shortMessage,
    String? message,
    String? image,
    String? status,
    String? createdAt,
  }) {
    return NotificationEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      shortMessage: shortMessage ?? this.shortMessage,
      message: message ?? this.message,
      image: image ?? this.image,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
