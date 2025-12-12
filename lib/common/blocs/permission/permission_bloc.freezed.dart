// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'permission_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PermissionState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PermissionState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionState()';
  }
}

/// @nodoc
class $PermissionStateCopyWith<$Res> {
  $PermissionStateCopyWith(
      PermissionState _, $Res Function(PermissionState) __);
}

/// Adds pattern-matching-related methods to [PermissionState].
extension PermissionStatePatterns on PermissionState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Granted value)? granted,
    TResult Function(_Denied value)? denied,
    TResult Function(_PermanentlyDenied value)? permanentlyDenied,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Granted() when granted != null:
        return granted(_that);
      case _Denied() when denied != null:
        return denied(_that);
      case _PermanentlyDenied() when permanentlyDenied != null:
        return permanentlyDenied(_that);
      case _Failure() when failure != null:
        return failure(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Granted value) granted,
    required TResult Function(_Denied value) denied,
    required TResult Function(_PermanentlyDenied value) permanentlyDenied,
    required TResult Function(_Failure value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial(_that);
      case _Granted():
        return granted(_that);
      case _Denied():
        return denied(_that);
      case _PermanentlyDenied():
        return permanentlyDenied(_that);
      case _Failure():
        return failure(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Granted value)? granted,
    TResult? Function(_Denied value)? denied,
    TResult? Function(_PermanentlyDenied value)? permanentlyDenied,
    TResult? Function(_Failure value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Granted() when granted != null:
        return granted(_that);
      case _Denied() when denied != null:
        return denied(_that);
      case _PermanentlyDenied() when permanentlyDenied != null:
        return permanentlyDenied(_that);
      case _Failure() when failure != null:
        return failure(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? granted,
    TResult Function()? denied,
    TResult Function()? permanentlyDenied,
    TResult Function(Failure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial();
      case _Granted() when granted != null:
        return granted();
      case _Denied() when denied != null:
        return denied();
      case _PermanentlyDenied() when permanentlyDenied != null:
        return permanentlyDenied();
      case _Failure() when failure != null:
        return failure(_that.failure);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() granted,
    required TResult Function() denied,
    required TResult Function() permanentlyDenied,
    required TResult Function(Failure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial();
      case _Granted():
        return granted();
      case _Denied():
        return denied();
      case _PermanentlyDenied():
        return permanentlyDenied();
      case _Failure():
        return failure(_that.failure);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? granted,
    TResult? Function()? denied,
    TResult? Function()? permanentlyDenied,
    TResult? Function(Failure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial();
      case _Granted() when granted != null:
        return granted();
      case _Denied() when denied != null:
        return denied();
      case _PermanentlyDenied() when permanentlyDenied != null:
        return permanentlyDenied();
      case _Failure() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Initial implements PermissionState {
  const _Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionState.initial()';
  }
}

/// @nodoc

class _Granted implements PermissionState {
  const _Granted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Granted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionState.granted()';
  }
}

/// @nodoc

class _Denied implements PermissionState {
  const _Denied();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Denied);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionState.denied()';
  }
}

/// @nodoc

class _PermanentlyDenied implements PermissionState {
  const _PermanentlyDenied();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _PermanentlyDenied);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionState.permanentlyDenied()';
  }
}

/// @nodoc

class _Failure implements PermissionState {
  const _Failure(this.failure);

  final Failure failure;

  /// Create a copy of PermissionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FailureCopyWith<_Failure> get copyWith =>
      __$FailureCopyWithImpl<_Failure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Failure &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'PermissionState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res>
    implements $PermissionStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) =
      __$FailureCopyWithImpl;
  @useResult
  $Res call({Failure failure});
}

/// @nodoc
class __$FailureCopyWithImpl<$Res> implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

  /// Create a copy of PermissionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(_Failure(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure,
    ));
  }
}

/// @nodoc
mixin _$PermissionEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PermissionEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionEvent()';
  }
}

/// @nodoc
class $PermissionEventCopyWith<$Res> {
  $PermissionEventCopyWith(
      PermissionEvent _, $Res Function(PermissionEvent) __);
}

/// Adds pattern-matching-related methods to [PermissionEvent].
extension PermissionEventPatterns on PermissionEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CheckPermissions value)? checkPermissions,
    TResult Function(RequestPermissions value)? requestPermissions,
    TResult Function(OpenAppSettings value)? openAppSettings,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CheckPermissions() when checkPermissions != null:
        return checkPermissions(_that);
      case RequestPermissions() when requestPermissions != null:
        return requestPermissions(_that);
      case OpenAppSettings() when openAppSettings != null:
        return openAppSettings(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CheckPermissions value) checkPermissions,
    required TResult Function(RequestPermissions value) requestPermissions,
    required TResult Function(OpenAppSettings value) openAppSettings,
  }) {
    final _that = this;
    switch (_that) {
      case CheckPermissions():
        return checkPermissions(_that);
      case RequestPermissions():
        return requestPermissions(_that);
      case OpenAppSettings():
        return openAppSettings(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CheckPermissions value)? checkPermissions,
    TResult? Function(RequestPermissions value)? requestPermissions,
    TResult? Function(OpenAppSettings value)? openAppSettings,
  }) {
    final _that = this;
    switch (_that) {
      case CheckPermissions() when checkPermissions != null:
        return checkPermissions(_that);
      case RequestPermissions() when requestPermissions != null:
        return requestPermissions(_that);
      case OpenAppSettings() when openAppSettings != null:
        return openAppSettings(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkPermissions,
    TResult Function()? requestPermissions,
    TResult Function()? openAppSettings,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CheckPermissions() when checkPermissions != null:
        return checkPermissions();
      case RequestPermissions() when requestPermissions != null:
        return requestPermissions();
      case OpenAppSettings() when openAppSettings != null:
        return openAppSettings();
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkPermissions,
    required TResult Function() requestPermissions,
    required TResult Function() openAppSettings,
  }) {
    final _that = this;
    switch (_that) {
      case CheckPermissions():
        return checkPermissions();
      case RequestPermissions():
        return requestPermissions();
      case OpenAppSettings():
        return openAppSettings();
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkPermissions,
    TResult? Function()? requestPermissions,
    TResult? Function()? openAppSettings,
  }) {
    final _that = this;
    switch (_that) {
      case CheckPermissions() when checkPermissions != null:
        return checkPermissions();
      case RequestPermissions() when requestPermissions != null:
        return requestPermissions();
      case OpenAppSettings() when openAppSettings != null:
        return openAppSettings();
      case _:
        return null;
    }
  }
}

/// @nodoc

class CheckPermissions implements PermissionEvent {
  const CheckPermissions();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CheckPermissions);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionEvent.checkPermissions()';
  }
}

/// @nodoc

class RequestPermissions implements PermissionEvent {
  const RequestPermissions();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is RequestPermissions);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionEvent.requestPermissions()';
  }
}

/// @nodoc

class OpenAppSettings implements PermissionEvent {
  const OpenAppSettings();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OpenAppSettings);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PermissionEvent.openAppSettings()';
  }
}

// dart format on
