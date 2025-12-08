// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_lesson_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CourseLessonModel {
  int? get id;
  String? get title;
  @JsonKey(name: 'teacher_id')
  int? get teacherId;
  List<HanziModel>? get vocabularies;

  /// Create a copy of CourseLessonModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseLessonModelCopyWith<CourseLessonModel> get copyWith =>
      _$CourseLessonModelCopyWithImpl<CourseLessonModel>(
          this as CourseLessonModel, _$identity);

  /// Serializes this CourseLessonModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CourseLessonModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.teacherId, teacherId) ||
                other.teacherId == teacherId) &&
            const DeepCollectionEquality()
                .equals(other.vocabularies, vocabularies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, teacherId,
      const DeepCollectionEquality().hash(vocabularies));

  @override
  String toString() {
    return 'CourseLessonModel(id: $id, title: $title, teacherId: $teacherId, vocabularies: $vocabularies)';
  }
}

/// @nodoc
abstract mixin class $CourseLessonModelCopyWith<$Res> {
  factory $CourseLessonModelCopyWith(
          CourseLessonModel value, $Res Function(CourseLessonModel) _then) =
      _$CourseLessonModelCopyWithImpl;
  @useResult
  $Res call(
      {int? id,
      String? title,
      @JsonKey(name: 'teacher_id') int? teacherId,
      List<HanziModel>? vocabularies});
}

/// @nodoc
class _$CourseLessonModelCopyWithImpl<$Res>
    implements $CourseLessonModelCopyWith<$Res> {
  _$CourseLessonModelCopyWithImpl(this._self, this._then);

  final CourseLessonModel _self;
  final $Res Function(CourseLessonModel) _then;

  /// Create a copy of CourseLessonModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? teacherId = freezed,
    Object? vocabularies = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      teacherId: freezed == teacherId
          ? _self.teacherId
          : teacherId // ignore: cast_nullable_to_non_nullable
              as int?,
      vocabularies: freezed == vocabularies
          ? _self.vocabularies
          : vocabularies // ignore: cast_nullable_to_non_nullable
              as List<HanziModel>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CourseLessonModel].
extension CourseLessonModelPatterns on CourseLessonModel {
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
    TResult Function(_CourseLessonModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CourseLessonModel() when $default != null:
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
    TResult Function(_CourseLessonModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseLessonModel():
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
    TResult? Function(_CourseLessonModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseLessonModel() when $default != null:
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
            String? title,
            @JsonKey(name: 'teacher_id') int? teacherId,
            List<HanziModel>? vocabularies)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CourseLessonModel() when $default != null:
        return $default(
            _that.id, _that.title, _that.teacherId, _that.vocabularies);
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
            String? title,
            @JsonKey(name: 'teacher_id') int? teacherId,
            List<HanziModel>? vocabularies)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseLessonModel():
        return $default(
            _that.id, _that.title, _that.teacherId, _that.vocabularies);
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
            String? title,
            @JsonKey(name: 'teacher_id') int? teacherId,
            List<HanziModel>? vocabularies)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseLessonModel() when $default != null:
        return $default(
            _that.id, _that.title, _that.teacherId, _that.vocabularies);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CourseLessonModel implements CourseLessonModel {
  const _CourseLessonModel(
      {this.id,
      this.title,
      @JsonKey(name: 'teacher_id') this.teacherId,
      final List<HanziModel>? vocabularies})
      : _vocabularies = vocabularies;
  factory _CourseLessonModel.fromJson(Map<String, dynamic> json) =>
      _$CourseLessonModelFromJson(json);

  @override
  final int? id;
  @override
  final String? title;
  @override
  @JsonKey(name: 'teacher_id')
  final int? teacherId;
  final List<HanziModel>? _vocabularies;
  @override
  List<HanziModel>? get vocabularies {
    final value = _vocabularies;
    if (value == null) return null;
    if (_vocabularies is EqualUnmodifiableListView) return _vocabularies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of CourseLessonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CourseLessonModelCopyWith<_CourseLessonModel> get copyWith =>
      __$CourseLessonModelCopyWithImpl<_CourseLessonModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CourseLessonModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CourseLessonModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.teacherId, teacherId) ||
                other.teacherId == teacherId) &&
            const DeepCollectionEquality()
                .equals(other._vocabularies, _vocabularies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, teacherId,
      const DeepCollectionEquality().hash(_vocabularies));

  @override
  String toString() {
    return 'CourseLessonModel(id: $id, title: $title, teacherId: $teacherId, vocabularies: $vocabularies)';
  }
}

/// @nodoc
abstract mixin class _$CourseLessonModelCopyWith<$Res>
    implements $CourseLessonModelCopyWith<$Res> {
  factory _$CourseLessonModelCopyWith(
          _CourseLessonModel value, $Res Function(_CourseLessonModel) _then) =
      __$CourseLessonModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id,
      String? title,
      @JsonKey(name: 'teacher_id') int? teacherId,
      List<HanziModel>? vocabularies});
}

/// @nodoc
class __$CourseLessonModelCopyWithImpl<$Res>
    implements _$CourseLessonModelCopyWith<$Res> {
  __$CourseLessonModelCopyWithImpl(this._self, this._then);

  final _CourseLessonModel _self;
  final $Res Function(_CourseLessonModel) _then;

  /// Create a copy of CourseLessonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? teacherId = freezed,
    Object? vocabularies = freezed,
  }) {
    return _then(_CourseLessonModel(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      teacherId: freezed == teacherId
          ? _self.teacherId
          : teacherId // ignore: cast_nullable_to_non_nullable
              as int?,
      vocabularies: freezed == vocabularies
          ? _self._vocabularies
          : vocabularies // ignore: cast_nullable_to_non_nullable
              as List<HanziModel>?,
    ));
  }
}

// dart format on
