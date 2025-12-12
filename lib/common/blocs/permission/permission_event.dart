part of 'permission_bloc.dart';

@freezed
sealed class PermissionEvent with _$PermissionEvent {
  const factory PermissionEvent.checkPermissions() = CheckPermissions;
  const factory PermissionEvent.requestPermissions() = RequestPermissions;
  const factory PermissionEvent.openAppSettings() = OpenAppSettings;
}