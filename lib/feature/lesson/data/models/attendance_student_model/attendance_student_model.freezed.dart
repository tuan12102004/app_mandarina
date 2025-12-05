// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_student_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceStudentModel {
  int? get id;
  String? get fullname;
  @JsonKey(defaultValue: false)
  bool? get isChecked;
  String? get status;

  /// Create a copy of AttendanceStudentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceStudentModelCopyWith<AttendanceStudentModel> get copyWith =>
      _$AttendanceStudentModelCopyWithImpl<AttendanceStudentModel>(
          this as AttendanceStudentModel, _$identity);

  /// Serializes this AttendanceStudentModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceStudentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.isChecked, isChecked) ||
                other.isChecked == isChecked) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, fullname, isChecked, status);

  @override
  String toString() {
    return 'AttendanceStudentModel(id: $id, fullname: $fullname, isChecked: $isChecked, status: $status)';
  }
}

/// @nodoc
abstract mixin class $AttendanceStudentModelCopyWith<$Res> {
  factory $AttendanceStudentModelCopyWith(AttendanceStudentModel value,
          $Res Function(AttendanceStudentModel) _then) =
      _$AttendanceStudentModelCopyWithImpl;
  @useResult
  $Res call(
      {int? id,
      String? fullname,
      @JsonKey(defaultValue: false) bool? isChecked,
      String? status});
}

/// @nodoc
class _$AttendanceStudentModelCopyWithImpl<$Res>
    implements $AttendanceStudentModelCopyWith<$Res> {
  _$AttendanceStudentModelCopyWithImpl(this._self, this._then);

  final AttendanceStudentModel _self;
  final $Res Function(AttendanceStudentModel) _then;

  /// Create a copy of AttendanceStudentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? fullname = freezed,
    Object? isChecked = freezed,
    Object? status = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      fullname: freezed == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String?,
      isChecked: freezed == isChecked
          ? _self.isChecked
          : isChecked // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AttendanceStudentModel].
extension AttendanceStudentModelPatterns on AttendanceStudentModel {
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
    TResult Function(_AttendanceStudentModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceStudentModel() when $default != null:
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
    TResult Function(_AttendanceStudentModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceStudentModel():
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
    TResult? Function(_AttendanceStudentModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceStudentModel() when $default != null:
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
    TResult Function(int? id, String? fullname,
            @JsonKey(defaultValue: false) bool? isChecked, String? status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AttendanceStudentModel() when $default != null:
        return $default(
            _that.id, _that.fullname, _that.isChecked, _that.status);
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
    TResult Function(int? id, String? fullname,
            @JsonKey(defaultValue: false) bool? isChecked, String? status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceStudentModel():
        return $default(
            _that.id, _that.fullname, _that.isChecked, _that.status);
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
    TResult? Function(int? id, String? fullname,
            @JsonKey(defaultValue: false) bool? isChecked, String? status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AttendanceStudentModel() when $default != null:
        return $default(
            _that.id, _that.fullname, _that.isChecked, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AttendanceStudentModel implements AttendanceStudentModel {
  const _AttendanceStudentModel(
      {this.id,
      this.fullname,
      @JsonKey(defaultValue: false) this.isChecked,
      this.status});
  factory _AttendanceStudentModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceStudentModelFromJson(json);

  @override
  final int? id;
  @override
  final String? fullname;
  @override
  @JsonKey(defaultValue: false)
  final bool? isChecked;
  @override
  final String? status;

  /// Create a copy of AttendanceStudentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceStudentModelCopyWith<_AttendanceStudentModel> get copyWith =>
      __$AttendanceStudentModelCopyWithImpl<_AttendanceStudentModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AttendanceStudentModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceStudentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.isChecked, isChecked) ||
                other.isChecked == isChecked) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, fullname, isChecked, status);

  @override
  String toString() {
    return 'AttendanceStudentModel(id: $id, fullname: $fullname, isChecked: $isChecked, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceStudentModelCopyWith<$Res>
    implements $AttendanceStudentModelCopyWith<$Res> {
  factory _$AttendanceStudentModelCopyWith(_AttendanceStudentModel value,
          $Res Function(_AttendanceStudentModel) _then) =
      __$AttendanceStudentModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id,
      String? fullname,
      @JsonKey(defaultValue: false) bool? isChecked,
      String? status});
}

/// @nodoc
class __$AttendanceStudentModelCopyWithImpl<$Res>
    implements _$AttendanceStudentModelCopyWith<$Res> {
  __$AttendanceStudentModelCopyWithImpl(this._self, this._then);

  final _AttendanceStudentModel _self;
  final $Res Function(_AttendanceStudentModel) _then;

  /// Create a copy of AttendanceStudentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? fullname = freezed,
    Object? isChecked = freezed,
    Object? status = freezed,
  }) {
    return _then(_AttendanceStudentModel(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      fullname: freezed == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String?,
      isChecked: freezed == isChecked
          ? _self.isChecked
          : isChecked // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
