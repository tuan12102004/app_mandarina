import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/notificatione_entity.dart';
import '../../domain/usecase/delete_notification_usecase.dart';
import '../../domain/usecase/detail_notification_usecase.dart';
import '../../domain/usecase/update_read_all_notification_usecase.dart';


part 'notification_event.dart';
part 'notification_state.dart';
part 'notification_bloc.freezed.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final DeleteNotificationUsecase _deleteNotificationUsecase;
  final UpdateReadAllNotificationUsecase _updateReadAllNotificationUsecase;
  final DetailNotificationUsecase _detailNotificationUsecase;

  NotificationBloc({
    required DeleteNotificationUsecase deleteNotification,
    required UpdateReadAllNotificationUsecase updateReadAllNotification,
    required DetailNotificationUsecase detailNotification,
  })  : _deleteNotificationUsecase = deleteNotification,
        _updateReadAllNotificationUsecase = updateReadAllNotification,
        _detailNotificationUsecase = detailNotification,
        super(NotificationState()) {
    on<DeleteNotification>(_onDeleteNotification);
    on<UpdateReadAllNotification>(_onUpdateReadAllNotification);
    on<DetailNotification>(_onDetailNotification);
    on<ResetNotificationFlags>((event, emit) {
      emit(state.copyWith(
        isDeleted: false,
        deletedId: null,
        isSuccess: false,
      ));
    });
  }

  Future<void> _onDeleteNotification(DeleteNotification event, Emitter<NotificationState> emit) async {
    emit(state.copyWith( failure: null, isDeleted: false, deletedId: event.id));

    final res = await _deleteNotificationUsecase(DeleteNotificationParams(id: event.id));
    res.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (_) => emit(state.copyWith(isLoading: false, isDeleted: true, deletedId: event.id)),
    );
  }

  Future<void> _onUpdateReadAllNotification(UpdateReadAllNotification event, Emitter<NotificationState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final res = await _updateReadAllNotificationUsecase(NoParam());
    res.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (_) => emit(state.copyWith(isLoading: false, isSuccess: true)),
    );
  }

  Future<void> _onDetailNotification(DetailNotification event, Emitter<NotificationState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final res = await _detailNotificationUsecase(event.id);
    res.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (notification) => emit(state.copyWith(isLoading: false, detailNotification: notification)),
    );
  }
}
