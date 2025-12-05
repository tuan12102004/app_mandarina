// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'classroom_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClassroomModel {
  int? get id;
  String? get code;
  String? get name;
  String? get level;
  @JsonKey(name: 'link_meet')
  String? get linkMeet;
  @JsonKey(name: 'image')
  String? get imageUrl;
  String? get status;
  @JsonKey(name: 'max_students')
  String? get maxStudents;
  List<ScheduleModel>? get schedule;

  /// Create a copy of ClassroomModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassroomModelCopyWith<ClassroomModel> get copyWith =>
      _$ClassroomModelCopyWithImpl<ClassroomModel>(
          this as ClassroomModel, _$identity);

  /// Serializes this ClassroomModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassroomModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.linkMeet, linkMeet) ||
                other.linkMeet == linkMeet) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.maxStudents, maxStudents) ||
                other.maxStudents == maxStudents) &&
            const DeepCollectionEquality().equals(other.schedule, schedule));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      name,
      level,
      linkMeet,
      imageUrl,
      status,
      maxStudents,
      const DeepCollectionEquality().hash(schedule));

  @override
  String toString() {
    return 'ClassroomModel(id: $id, code: $code, name: $name, level: $level, linkMeet: $linkMeet, imageUrl: $imageUrl, status: $status, maxStudents: $maxStudents, schedule: $schedule)';
  }
}

/// @nodoc
abstract mixin class $ClassroomModelCopyWith<$Res> {
  factory $ClassroomModelCopyWith(
          ClassroomModel value, $Res Function(ClassroomModel) _then) =
      _$ClassroomModelCopyWithImpl;
  @useResult
  $Res call(
      {int? id,
      String? code,
      String? name,
      String? level,
      @JsonKey(name: 'link_meet') String? linkMeet,
      @JsonKey(name: 'image') String? imageUrl,
      String? status,
      @JsonKey(name: 'max_students') String? maxStudents,
      List<ScheduleModel>? schedule});
}

/// @nodoc
class _$ClassroomModelCopyWithImpl<$Res>
    implements $ClassroomModelCopyWith<$Res> {
  _$ClassroomModelCopyWithImpl(this._self, this._then);

  final ClassroomModel _self;
  final $Res Function(ClassroomModel) _then;

  /// Create a copy of ClassroomModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? level = freezed,
    Object? linkMeet = freezed,
    Object? imageUrl = freezed,
    Object? status = freezed,
    Object? maxStudents = freezed,
    Object? schedule = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as String?,
      linkMeet: freezed == linkMeet
          ? _self.linkMeet
          : linkMeet // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      maxStudents: freezed == maxStudents
          ? _self.maxStudents
          : maxStudents // ignore: cast_nullable_to_non_nullable
              as String?,
      schedule: freezed == schedule
          ? _self.schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as List<ScheduleModel>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ClassroomModel].
extension ClassroomModelPatterns on ClassroomModel {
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
    TResult Function(_ClassroomModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClassroomModel() when $default != null:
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
    TResult Function(_ClassroomModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassroomModel():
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
    TResult? Function(_ClassroomModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassroomModel() when $default != null:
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
            int? id,
            String? code,
            String? name,
            String? level,
            @JsonKey(name: 'link_meet') String? linkMeet,
            @JsonKey(name: 'image') String? imageUrl,
            String? status,
            @JsonKey(name: 'max_students') String? maxStudents,
            List<ScheduleModel>? schedule)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClassroomModel() when $default != null:
        return $default(
            _that.id,
            _that.code,
            _that.name,
            _that.level,
            _that.linkMeet,
            _that.imageUrl,
            _that.status,
            _that.maxStudents,
            _that.schedule);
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
            int? id,
            String? code,
            String? name,
            String? level,
            @JsonKey(name: 'link_meet') String? linkMeet,
            @JsonKey(name: 'image') String? imageUrl,
            String? status,
            @JsonKey(name: 'max_students') String? maxStudents,
            List<ScheduleModel>? schedule)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassroomModel():
        return $default(
            _that.id,
            _that.code,
            _that.name,
            _that.level,
            _that.linkMeet,
            _that.imageUrl,
            _that.status,
            _that.maxStudents,
            _that.schedule);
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
            int? id,
            String? code,
            String? name,
            String? level,
            @JsonKey(name: 'link_meet') String? linkMeet,
            @JsonKey(name: 'image') String? imageUrl,
            String? status,
            @JsonKey(name: 'max_students') String? maxStudents,
            List<ScheduleModel>? schedule)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassroomModel() when $default != null:
        return $default(
            _that.id,
            _that.code,
            _that.name,
            _that.level,
            _that.linkMeet,
            _that.imageUrl,
            _that.status,
            _that.maxStudents,
            _that.schedule);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ClassroomModel implements ClassroomModel {
  const _ClassroomModel(
      {this.id,
      this.code,
      this.name,
      this.level,
      @JsonKey(name: 'link_meet') this.linkMeet,
      @JsonKey(name: 'image') this.imageUrl,
      this.status,
      @JsonKey(name: 'max_students') this.maxStudents,
      final List<ScheduleModel>? schedule})
      : _schedule = schedule;
  factory _ClassroomModel.fromJson(Map<String, dynamic> json) =>
      _$ClassroomModelFromJson(json);

  @override
  final int? id;
  @override
  final String? code;
  @override
  final String? name;
  @override
  final String? level;
  @override
  @JsonKey(name: 'link_meet')
  final String? linkMeet;
  @override
  @JsonKey(name: 'image')
  final String? imageUrl;
  @override
  final String? status;
  @override
  @JsonKey(name: 'max_students')
  final String? maxStudents;
  final List<ScheduleModel>? _schedule;
  @override
  List<ScheduleModel>? get schedule {
    final value = _schedule;
    if (value == null) return null;
    if (_schedule is EqualUnmodifiableListView) return _schedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of ClassroomModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClassroomModelCopyWith<_ClassroomModel> get copyWith =>
      __$ClassroomModelCopyWithImpl<_ClassroomModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ClassroomModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClassroomModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.linkMeet, linkMeet) ||
                other.linkMeet == linkMeet) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.maxStudents, maxStudents) ||
                other.maxStudents == maxStudents) &&
            const DeepCollectionEquality().equals(other._schedule, _schedule));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      name,
      level,
      linkMeet,
      imageUrl,
      status,
      maxStudents,
      const DeepCollectionEquality().hash(_schedule));

  @override
  String toString() {
    return 'ClassroomModel(id: $id, code: $code, name: $name, level: $level, linkMeet: $linkMeet, imageUrl: $imageUrl, status: $status, maxStudents: $maxStudents, schedule: $schedule)';
  }
}

/// @nodoc
abstract mixin class _$ClassroomModelCopyWith<$Res>
    implements $ClassroomModelCopyWith<$Res> {
  factory _$ClassroomModelCopyWith(
          _ClassroomModel value, $Res Function(_ClassroomModel) _then) =
      __$ClassroomModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id,
      String? code,
      String? name,
      String? level,
      @JsonKey(name: 'link_meet') String? linkMeet,
      @JsonKey(name: 'image') String? imageUrl,
      String? status,
      @JsonKey(name: 'max_students') String? maxStudents,
      List<ScheduleModel>? schedule});
}

/// @nodoc
class __$ClassroomModelCopyWithImpl<$Res>
    implements _$ClassroomModelCopyWith<$Res> {
  __$ClassroomModelCopyWithImpl(this._self, this._then);

  final _ClassroomModel _self;
  final $Res Function(_ClassroomModel) _then;

  /// Create a copy of ClassroomModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? level = freezed,
    Object? linkMeet = freezed,
    Object? imageUrl = freezed,
    Object? status = freezed,
    Object? maxStudents = freezed,
    Object? schedule = freezed,
  }) {
    return _then(_ClassroomModel(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as String?,
      linkMeet: freezed == linkMeet
          ? _self.linkMeet
          : linkMeet // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      maxStudents: freezed == maxStudents
          ? _self.maxStudents
          : maxStudents // ignore: cast_nullable_to_non_nullable
              as String?,
      schedule: freezed == schedule
          ? _self._schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as List<ScheduleModel>?,
    ));
  }
}

// dart format on
