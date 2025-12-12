part of 'permission_bloc.dart';

@freezed
sealed class PermissionState with _$PermissionState {
  const factory PermissionState.initial() = _Initial;
  const factory PermissionState.granted() = _Granted;
  const factory PermissionState.denied() = _Denied;
  const factory PermissionState.permanentlyDenied() = _PermanentlyDenied;
  const factory PermissionState.failure(Failure failure) = _Failure;
}