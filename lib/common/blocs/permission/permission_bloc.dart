import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/errors/failure.dart';

part 'permission_state.dart';
part 'permission_event.dart';
part 'permission_bloc.freezed.dart';

class PermissionBloc extends Bloc<PermissionEvent, PermissionState> {
  AppLifecycleListener? _lifecycleListener;

  PermissionBloc() : super(const PermissionState.initial()) {
    on<CheckPermissions>(_onCheckPermissions);
    on<RequestPermissions>(_onRequestPermissions);
    on<OpenAppSettings>(_onOpenAppSettings);

    _setupLifecycleListener();
  }

  void _setupLifecycleListener() {
    _lifecycleListener = AppLifecycleListener(
      onResume: () {
        add(CheckPermissions());
      },
    );
  }

  @override
  Future<void> close() {
    _lifecycleListener?.dispose();
    return super.close();
  }

  List<Permission> get _requiredPermissions {
    List<Permission> permissions = [Permission.camera];

    if (Platform.isIOS) {
      permissions.add(Permission.photos);
    } else if (Platform.isAndroid) {
      permissions.addAll([Permission.storage, Permission.photos]);
    }

    return permissions;
  }

  Future<void> _onCheckPermissions(
    CheckPermissions event,
    Emitter<PermissionState> emit,
  ) async {
    try {
      final permissions = _requiredPermissions;
      final statuses = <Permission, PermissionStatus>{};

      for (var permission in permissions) {
        statuses[permission] = await permission.status;
      }

      final cameraStatus = statuses[Permission.camera]!;

      PermissionStatus? photoStatus;
      if (Platform.isIOS) {
        photoStatus = statuses[Permission.photos];
      } else if (Platform.isAndroid) {
        photoStatus = statuses[Permission.photos]!.isDenied
            ? statuses[Permission.storage]
            : statuses[Permission.photos];
      }

      if (cameraStatus.isGranted && (photoStatus?.isGranted ?? false)) {
        emit(PermissionState.granted());
      } else if ((photoStatus?.isPermanentlyDenied ?? false) ||
          cameraStatus.isPermanentlyDenied) {
        emit(PermissionState.permanentlyDenied());
      } else {
        emit(PermissionState.denied());
      }
    } catch (e) {
      emit(PermissionState.failure(Failure(err: e.toString())));
    }
  }

  Future<void> _onRequestPermissions(
    RequestPermissions event,
    Emitter<PermissionState> emit,
  ) async {
    try {
      final permissions = _requiredPermissions;
      final statuses = <Permission, PermissionStatus>{};

      for (var permission in permissions) {
        statuses[permission] = await permission.request();
      }

      final cameraStatus = statuses[Permission.camera]!;

      PermissionStatus? photoStatus;
      if (Platform.isIOS) {
        photoStatus = statuses[Permission.photos];
      } else if (Platform.isAndroid) {
        photoStatus =
            statuses[Permission.photos] ?? statuses[Permission.storage];
      }

      if (cameraStatus.isGranted && (photoStatus?.isGranted ?? false)) {
        emit(PermissionState.granted());
      } else if (cameraStatus.isPermanentlyDenied ||
          (photoStatus?.isPermanentlyDenied ?? false)) {
        emit(PermissionState.permanentlyDenied());
      } else {
        emit(PermissionState.denied());
      }
    } catch (e) {
      emit(PermissionState.failure(Failure(err: e.toString())));
    }
  }

  Future<void> _onOpenAppSettings(
    OpenAppSettings event,
    Emitter<PermissionState> emit,
  ) async {
    try {
      final opened = await openAppSettings();
      if (!opened) {
        emit(
          PermissionState.failure(Failure(err: "Không thể mở App Settings")),
        );
      }
    } catch (e) {
      emit(PermissionState.failure(Failure(err: e.toString())));
    }
  }
}
