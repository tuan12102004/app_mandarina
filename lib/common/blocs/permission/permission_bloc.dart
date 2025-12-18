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
      onResume: () => add(CheckPermissions()),
    );
  }

  @override
  Future<void> close() {
    _lifecycleListener?.dispose();
    return super.close();
  }

  /// Danh sách quyền cần request
  List<Permission> get _requiredPermissions {
    final permissions = <Permission>[Permission.camera];

    if (Platform.isIOS) {
      permissions.add(Permission.photos);
    } else if (Platform.isAndroid) {
      if (Platform.version.contains('13') || Platform.version.compareTo('33') >= 0) {
        // Android 13+
        permissions.add(Permission.photos); // READ_MEDIA_IMAGES
      } else {
        // Android < 13
        permissions.add(Permission.storage);
      }
    }

    return permissions;
  }

  /// Check trạng thái các quyền
  Future<void> _onCheckPermissions(
      CheckPermissions event, Emitter<PermissionState> emit) async {
    try {
      final statuses = await _getPermissionsStatus();

      if (statuses.values.every((s) => s.isGranted)) {
        emit(PermissionState.granted());
      } else if (statuses.values.any((s) => s.isPermanentlyDenied)) {
        emit(PermissionState.permanentlyDenied());
      } else {
        emit(PermissionState.denied());
      }
    } catch (e) {
      emit(PermissionState.failure(Failure(err: e.toString())));
    }
  }

  /// Request quyền từ người dùng
  Future<void> _onRequestPermissions(
      RequestPermissions event, Emitter<PermissionState> emit) async {
    try {
      final statuses = <Permission, PermissionStatus>{};
      for (var p in _requiredPermissions) {
        statuses[p] = await p.request();
      }

      if (statuses.values.every((s) => s.isGranted)) {
        emit(PermissionState.granted());
      } else if (statuses.values.any((s) => s.isPermanentlyDenied)) {
        emit(PermissionState.permanentlyDenied());
      } else {
        emit(PermissionState.denied());
      }
    } catch (e) {
      emit(PermissionState.failure(Failure(err: e.toString())));
    }
  }

  /// Mở App Settings khi quyền bị permanently denied
  Future<void> _onOpenAppSettings(
      OpenAppSettings event, Emitter<PermissionState> emit) async {
    try {
      final opened = await openAppSettings();
      if (!opened) {
        emit(PermissionState.failure(
            Failure(err: "Không thể mở App Settings")));
      }
    } catch (e) {
      emit(PermissionState.failure(Failure(err: e.toString())));
    }
  }

  /// Check trạng thái permission nhanh
  Future<bool> checkAllPermissions() async {
    final statuses = await _getPermissionsStatus();
    return statuses.values.every((s) => s.isGranted);
  }

  /// Lấy status của các permission
  Future<Map<Permission, PermissionStatus>> _getPermissionsStatus() async {
    final map = <Permission, PermissionStatus>{};
    for (var p in _requiredPermissions) {
      map[p] = await p.status;
    }
    return map;
  }
}
