// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is NotificationEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NotificationEvent()';
  }
}

/// @nodoc
class $NotificationEventCopyWith<$Res> {
  $NotificationEventCopyWith(
      NotificationEvent _, $Res Function(NotificationEvent) __);
}

/// Adds pattern-matching-related methods to [NotificationEvent].
extension NotificationEventPatterns on NotificationEvent {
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
    TResult Function(ResetNotificationFlags value)? resetNotificationFlags,
    TResult Function(DeleteNotification value)? deleteNotification,
    TResult Function(DetailNotification value)? detailNotification,
    TResult Function(UpdateReadAllNotification value)?
        updateReadAllNotification,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ResetNotificationFlags() when resetNotificationFlags != null:
        return resetNotificationFlags(_that);
      case DeleteNotification() when deleteNotification != null:
        return deleteNotification(_that);
      case DetailNotification() when detailNotification != null:
        return detailNotification(_that);
      case UpdateReadAllNotification() when updateReadAllNotification != null:
        return updateReadAllNotification(_that);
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
    required TResult Function(ResetNotificationFlags value)
        resetNotificationFlags,
    required TResult Function(DeleteNotification value) deleteNotification,
    required TResult Function(DetailNotification value) detailNotification,
    required TResult Function(UpdateReadAllNotification value)
        updateReadAllNotification,
  }) {
    final _that = this;
    switch (_that) {
      case ResetNotificationFlags():
        return resetNotificationFlags(_that);
      case DeleteNotification():
        return deleteNotification(_that);
      case DetailNotification():
        return detailNotification(_that);
      case UpdateReadAllNotification():
        return updateReadAllNotification(_that);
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
    TResult? Function(ResetNotificationFlags value)? resetNotificationFlags,
    TResult? Function(DeleteNotification value)? deleteNotification,
    TResult? Function(DetailNotification value)? detailNotification,
    TResult? Function(UpdateReadAllNotification value)?
        updateReadAllNotification,
  }) {
    final _that = this;
    switch (_that) {
      case ResetNotificationFlags() when resetNotificationFlags != null:
        return resetNotificationFlags(_that);
      case DeleteNotification() when deleteNotification != null:
        return deleteNotification(_that);
      case DetailNotification() when detailNotification != null:
        return detailNotification(_that);
      case UpdateReadAllNotification() when updateReadAllNotification != null:
        return updateReadAllNotification(_that);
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
    TResult Function()? resetNotificationFlags,
    TResult Function(int id)? deleteNotification,
    TResult Function(int id)? detailNotification,
    TResult Function()? updateReadAllNotification,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ResetNotificationFlags() when resetNotificationFlags != null:
        return resetNotificationFlags();
      case DeleteNotification() when deleteNotification != null:
        return deleteNotification(_that.id);
      case DetailNotification() when detailNotification != null:
        return detailNotification(_that.id);
      case UpdateReadAllNotification() when updateReadAllNotification != null:
        return updateReadAllNotification();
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
    required TResult Function() resetNotificationFlags,
    required TResult Function(int id) deleteNotification,
    required TResult Function(int id) detailNotification,
    required TResult Function() updateReadAllNotification,
  }) {
    final _that = this;
    switch (_that) {
      case ResetNotificationFlags():
        return resetNotificationFlags();
      case DeleteNotification():
        return deleteNotification(_that.id);
      case DetailNotification():
        return detailNotification(_that.id);
      case UpdateReadAllNotification():
        return updateReadAllNotification();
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
    TResult? Function()? resetNotificationFlags,
    TResult? Function(int id)? deleteNotification,
    TResult? Function(int id)? detailNotification,
    TResult? Function()? updateReadAllNotification,
  }) {
    final _that = this;
    switch (_that) {
      case ResetNotificationFlags() when resetNotificationFlags != null:
        return resetNotificationFlags();
      case DeleteNotification() when deleteNotification != null:
        return deleteNotification(_that.id);
      case DetailNotification() when detailNotification != null:
        return detailNotification(_that.id);
      case UpdateReadAllNotification() when updateReadAllNotification != null:
        return updateReadAllNotification();
      case _:
        return null;
    }
  }
}

/// @nodoc

class ResetNotificationFlags implements NotificationEvent {
  ResetNotificationFlags();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ResetNotificationFlags);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NotificationEvent.resetNotificationFlags()';
  }
}

/// @nodoc

class DeleteNotification implements NotificationEvent {
  DeleteNotification({required this.id});

  final int id;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteNotificationCopyWith<DeleteNotification> get copyWith =>
      _$DeleteNotificationCopyWithImpl<DeleteNotification>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteNotification &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'NotificationEvent.deleteNotification(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteNotificationCopyWith<$Res>
    implements $NotificationEventCopyWith<$Res> {
  factory $DeleteNotificationCopyWith(
          DeleteNotification value, $Res Function(DeleteNotification) _then) =
      _$DeleteNotificationCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteNotificationCopyWithImpl<$Res>
    implements $DeleteNotificationCopyWith<$Res> {
  _$DeleteNotificationCopyWithImpl(this._self, this._then);

  final DeleteNotification _self;
  final $Res Function(DeleteNotification) _then;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteNotification(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DetailNotification implements NotificationEvent {
  DetailNotification({required this.id});

  final int id;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DetailNotificationCopyWith<DetailNotification> get copyWith =>
      _$DetailNotificationCopyWithImpl<DetailNotification>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DetailNotification &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'NotificationEvent.detailNotification(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DetailNotificationCopyWith<$Res>
    implements $NotificationEventCopyWith<$Res> {
  factory $DetailNotificationCopyWith(
          DetailNotification value, $Res Function(DetailNotification) _then) =
      _$DetailNotificationCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DetailNotificationCopyWithImpl<$Res>
    implements $DetailNotificationCopyWith<$Res> {
  _$DetailNotificationCopyWithImpl(this._self, this._then);

  final DetailNotification _self;
  final $Res Function(DetailNotification) _then;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DetailNotification(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class UpdateReadAllNotification implements NotificationEvent {
  UpdateReadAllNotification();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateReadAllNotification);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NotificationEvent.updateReadAllNotification()';
  }
}

/// @nodoc
mixin _$NotificationState {
  dynamic get isLoading;
  dynamic get isSuccess;
  Failure? get failure;
  NotificationEntity? get detailNotification;
  bool get isDeleted;
  int? get deletedId;

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationStateCopyWith<NotificationState> get copyWith =>
      _$NotificationStateCopyWithImpl<NotificationState>(
          this as NotificationState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationState &&
            const DeepCollectionEquality().equals(other.isLoading, isLoading) &&
            const DeepCollectionEquality().equals(other.isSuccess, isSuccess) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.detailNotification, detailNotification) ||
                other.detailNotification == detailNotification) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.deletedId, deletedId) ||
                other.deletedId == deletedId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(isLoading),
      const DeepCollectionEquality().hash(isSuccess),
      failure,
      detailNotification,
      isDeleted,
      deletedId);

  @override
  String toString() {
    return 'NotificationState(isLoading: $isLoading, isSuccess: $isSuccess, failure: $failure, detailNotification: $detailNotification, isDeleted: $isDeleted, deletedId: $deletedId)';
  }
}

/// @nodoc
abstract mixin class $NotificationStateCopyWith<$Res> {
  factory $NotificationStateCopyWith(
          NotificationState value, $Res Function(NotificationState) _then) =
      _$NotificationStateCopyWithImpl;
  @useResult
  $Res call(
      {dynamic isLoading,
      dynamic isSuccess,
      Failure? failure,
      NotificationEntity? detailNotification,
      bool isDeleted,
      int? deletedId});
}

/// @nodoc
class _$NotificationStateCopyWithImpl<$Res>
    implements $NotificationStateCopyWith<$Res> {
  _$NotificationStateCopyWithImpl(this._self, this._then);

  final NotificationState _self;
  final $Res Function(NotificationState) _then;

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = freezed,
    Object? isSuccess = freezed,
    Object? failure = freezed,
    Object? detailNotification = freezed,
    Object? isDeleted = null,
    Object? deletedId = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: freezed == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isSuccess: freezed == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as dynamic,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      detailNotification: freezed == detailNotification
          ? _self.detailNotification
          : detailNotification // ignore: cast_nullable_to_non_nullable
              as NotificationEntity?,
      isDeleted: null == isDeleted
          ? _self.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      deletedId: freezed == deletedId
          ? _self.deletedId
          : deletedId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [NotificationState].
extension NotificationStatePatterns on NotificationState {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_NotificationState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationState() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_NotificationState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationState():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_NotificationState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationState() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            dynamic isLoading,
            dynamic isSuccess,
            Failure? failure,
            NotificationEntity? detailNotification,
            bool isDeleted,
            int? deletedId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationState() when $default != null:
        return $default(_that.isLoading, _that.isSuccess, _that.failure,
            _that.detailNotification, _that.isDeleted, _that.deletedId);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            dynamic isLoading,
            dynamic isSuccess,
            Failure? failure,
            NotificationEntity? detailNotification,
            bool isDeleted,
            int? deletedId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationState():
        return $default(_that.isLoading, _that.isSuccess, _that.failure,
            _that.detailNotification, _that.isDeleted, _that.deletedId);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            dynamic isLoading,
            dynamic isSuccess,
            Failure? failure,
            NotificationEntity? detailNotification,
            bool isDeleted,
            int? deletedId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationState() when $default != null:
        return $default(_that.isLoading, _that.isSuccess, _that.failure,
            _that.detailNotification, _that.isDeleted, _that.deletedId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _NotificationState implements NotificationState {
  _NotificationState(
      {this.isLoading = false,
      this.isSuccess = false,
      this.failure,
      this.detailNotification,
      this.isDeleted = false,
      this.deletedId});

  @override
  @JsonKey()
  final dynamic isLoading;
  @override
  @JsonKey()
  final dynamic isSuccess;
  @override
  final Failure? failure;
  @override
  final NotificationEntity? detailNotification;
  @override
  @JsonKey()
  final bool isDeleted;
  @override
  final int? deletedId;

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NotificationStateCopyWith<_NotificationState> get copyWith =>
      __$NotificationStateCopyWithImpl<_NotificationState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NotificationState &&
            const DeepCollectionEquality().equals(other.isLoading, isLoading) &&
            const DeepCollectionEquality().equals(other.isSuccess, isSuccess) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.detailNotification, detailNotification) ||
                other.detailNotification == detailNotification) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.deletedId, deletedId) ||
                other.deletedId == deletedId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(isLoading),
      const DeepCollectionEquality().hash(isSuccess),
      failure,
      detailNotification,
      isDeleted,
      deletedId);

  @override
  String toString() {
    return 'NotificationState(isLoading: $isLoading, isSuccess: $isSuccess, failure: $failure, detailNotification: $detailNotification, isDeleted: $isDeleted, deletedId: $deletedId)';
  }
}

/// @nodoc
abstract mixin class _$NotificationStateCopyWith<$Res>
    implements $NotificationStateCopyWith<$Res> {
  factory _$NotificationStateCopyWith(
          _NotificationState value, $Res Function(_NotificationState) _then) =
      __$NotificationStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {dynamic isLoading,
      dynamic isSuccess,
      Failure? failure,
      NotificationEntity? detailNotification,
      bool isDeleted,
      int? deletedId});
}

/// @nodoc
class __$NotificationStateCopyWithImpl<$Res>
    implements _$NotificationStateCopyWith<$Res> {
  __$NotificationStateCopyWithImpl(this._self, this._then);

  final _NotificationState _self;
  final $Res Function(_NotificationState) _then;

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = freezed,
    Object? isSuccess = freezed,
    Object? failure = freezed,
    Object? detailNotification = freezed,
    Object? isDeleted = null,
    Object? deletedId = freezed,
  }) {
    return _then(_NotificationState(
      isLoading: freezed == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isSuccess: freezed == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as dynamic,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      detailNotification: freezed == detailNotification
          ? _self.detailNotification
          : detailNotification // ignore: cast_nullable_to_non_nullable
              as NotificationEntity?,
      isDeleted: null == isDeleted
          ? _self.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      deletedId: freezed == deletedId
          ? _self.deletedId
          : deletedId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
