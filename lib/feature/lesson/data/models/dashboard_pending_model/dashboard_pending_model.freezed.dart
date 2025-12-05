// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_pending_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardPendingModel {
  @JsonKey(name: 'total_pending')
  int? get totalPending;
  @JsonKey(name: 'pending_this_week')
  int? get pendingThisWeek;

  /// Create a copy of DashboardPendingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DashboardPendingModelCopyWith<DashboardPendingModel> get copyWith =>
      _$DashboardPendingModelCopyWithImpl<DashboardPendingModel>(
          this as DashboardPendingModel, _$identity);

  /// Serializes this DashboardPendingModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DashboardPendingModel &&
            (identical(other.totalPending, totalPending) ||
                other.totalPending == totalPending) &&
            (identical(other.pendingThisWeek, pendingThisWeek) ||
                other.pendingThisWeek == pendingThisWeek));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalPending, pendingThisWeek);

  @override
  String toString() {
    return 'DashboardPendingModel(totalPending: $totalPending, pendingThisWeek: $pendingThisWeek)';
  }
}

/// @nodoc
abstract mixin class $DashboardPendingModelCopyWith<$Res> {
  factory $DashboardPendingModelCopyWith(DashboardPendingModel value,
          $Res Function(DashboardPendingModel) _then) =
      _$DashboardPendingModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_pending') int? totalPending,
      @JsonKey(name: 'pending_this_week') int? pendingThisWeek});
}

/// @nodoc
class _$DashboardPendingModelCopyWithImpl<$Res>
    implements $DashboardPendingModelCopyWith<$Res> {
  _$DashboardPendingModelCopyWithImpl(this._self, this._then);

  final DashboardPendingModel _self;
  final $Res Function(DashboardPendingModel) _then;

  /// Create a copy of DashboardPendingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPending = freezed,
    Object? pendingThisWeek = freezed,
  }) {
    return _then(_self.copyWith(
      totalPending: freezed == totalPending
          ? _self.totalPending
          : totalPending // ignore: cast_nullable_to_non_nullable
              as int?,
      pendingThisWeek: freezed == pendingThisWeek
          ? _self.pendingThisWeek
          : pendingThisWeek // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DashboardPendingModel].
extension DashboardPendingModelPatterns on DashboardPendingModel {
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
    TResult Function(_DashboardPendingModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardPendingModel() when $default != null:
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
    TResult Function(_DashboardPendingModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardPendingModel():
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
    TResult? Function(_DashboardPendingModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardPendingModel() when $default != null:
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
    TResult Function(@JsonKey(name: 'total_pending') int? totalPending,
            @JsonKey(name: 'pending_this_week') int? pendingThisWeek)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardPendingModel() when $default != null:
        return $default(_that.totalPending, _that.pendingThisWeek);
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
    TResult Function(@JsonKey(name: 'total_pending') int? totalPending,
            @JsonKey(name: 'pending_this_week') int? pendingThisWeek)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardPendingModel():
        return $default(_that.totalPending, _that.pendingThisWeek);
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
    TResult? Function(@JsonKey(name: 'total_pending') int? totalPending,
            @JsonKey(name: 'pending_this_week') int? pendingThisWeek)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardPendingModel() when $default != null:
        return $default(_that.totalPending, _that.pendingThisWeek);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DashboardPendingModel implements DashboardPendingModel {
  const _DashboardPendingModel(
      {@JsonKey(name: 'total_pending') required this.totalPending,
      @JsonKey(name: 'pending_this_week') required this.pendingThisWeek});
  factory _DashboardPendingModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardPendingModelFromJson(json);

  @override
  @JsonKey(name: 'total_pending')
  final int? totalPending;
  @override
  @JsonKey(name: 'pending_this_week')
  final int? pendingThisWeek;

  /// Create a copy of DashboardPendingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DashboardPendingModelCopyWith<_DashboardPendingModel> get copyWith =>
      __$DashboardPendingModelCopyWithImpl<_DashboardPendingModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DashboardPendingModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DashboardPendingModel &&
            (identical(other.totalPending, totalPending) ||
                other.totalPending == totalPending) &&
            (identical(other.pendingThisWeek, pendingThisWeek) ||
                other.pendingThisWeek == pendingThisWeek));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalPending, pendingThisWeek);

  @override
  String toString() {
    return 'DashboardPendingModel(totalPending: $totalPending, pendingThisWeek: $pendingThisWeek)';
  }
}

/// @nodoc
abstract mixin class _$DashboardPendingModelCopyWith<$Res>
    implements $DashboardPendingModelCopyWith<$Res> {
  factory _$DashboardPendingModelCopyWith(_DashboardPendingModel value,
          $Res Function(_DashboardPendingModel) _then) =
      __$DashboardPendingModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_pending') int? totalPending,
      @JsonKey(name: 'pending_this_week') int? pendingThisWeek});
}

/// @nodoc
class __$DashboardPendingModelCopyWithImpl<$Res>
    implements _$DashboardPendingModelCopyWith<$Res> {
  __$DashboardPendingModelCopyWithImpl(this._self, this._then);

  final _DashboardPendingModel _self;
  final $Res Function(_DashboardPendingModel) _then;

  /// Create a copy of DashboardPendingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalPending = freezed,
    Object? pendingThisWeek = freezed,
  }) {
    return _then(_DashboardPendingModel(
      totalPending: freezed == totalPending
          ? _self.totalPending
          : totalPending // ignore: cast_nullable_to_non_nullable
              as int?,
      pendingThisWeek: freezed == pendingThisWeek
          ? _self.pendingThisWeek
          : pendingThisWeek // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
