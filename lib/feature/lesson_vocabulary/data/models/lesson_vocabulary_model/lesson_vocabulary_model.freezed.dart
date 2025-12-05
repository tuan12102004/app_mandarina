// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_vocabulary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonVocabularyModel {
  int? get id;
  String? get title;
  List<HanziModel>? get vocabularies;

  /// Create a copy of LessonVocabularyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LessonVocabularyModelCopyWith<LessonVocabularyModel> get copyWith =>
      _$LessonVocabularyModelCopyWithImpl<LessonVocabularyModel>(
          this as LessonVocabularyModel, _$identity);

  /// Serializes this LessonVocabularyModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LessonVocabularyModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality()
                .equals(other.vocabularies, vocabularies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title,
      const DeepCollectionEquality().hash(vocabularies));

  @override
  String toString() {
    return 'LessonVocabularyModel(id: $id, title: $title, vocabularies: $vocabularies)';
  }
}

/// @nodoc
abstract mixin class $LessonVocabularyModelCopyWith<$Res> {
  factory $LessonVocabularyModelCopyWith(LessonVocabularyModel value,
          $Res Function(LessonVocabularyModel) _then) =
      _$LessonVocabularyModelCopyWithImpl;
  @useResult
  $Res call({int? id, String? title, List<HanziModel>? vocabularies});
}

/// @nodoc
class _$LessonVocabularyModelCopyWithImpl<$Res>
    implements $LessonVocabularyModelCopyWith<$Res> {
  _$LessonVocabularyModelCopyWithImpl(this._self, this._then);

  final LessonVocabularyModel _self;
  final $Res Function(LessonVocabularyModel) _then;

  /// Create a copy of LessonVocabularyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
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
      vocabularies: freezed == vocabularies
          ? _self.vocabularies
          : vocabularies // ignore: cast_nullable_to_non_nullable
              as List<HanziModel>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [LessonVocabularyModel].
extension LessonVocabularyModelPatterns on LessonVocabularyModel {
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
    TResult Function(_LessonVocabularyModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LessonVocabularyModel() when $default != null:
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
    TResult Function(_LessonVocabularyModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonVocabularyModel():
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
    TResult? Function(_LessonVocabularyModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonVocabularyModel() when $default != null:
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
    TResult Function(int? id, String? title, List<HanziModel>? vocabularies)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LessonVocabularyModel() when $default != null:
        return $default(_that.id, _that.title, _that.vocabularies);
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
    TResult Function(int? id, String? title, List<HanziModel>? vocabularies)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonVocabularyModel():
        return $default(_that.id, _that.title, _that.vocabularies);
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
    TResult? Function(int? id, String? title, List<HanziModel>? vocabularies)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonVocabularyModel() when $default != null:
        return $default(_that.id, _that.title, _that.vocabularies);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LessonVocabularyModel implements LessonVocabularyModel {
  const _LessonVocabularyModel(
      {this.id, this.title, final List<HanziModel>? vocabularies})
      : _vocabularies = vocabularies;
  factory _LessonVocabularyModel.fromJson(Map<String, dynamic> json) =>
      _$LessonVocabularyModelFromJson(json);

  @override
  final int? id;
  @override
  final String? title;
  final List<HanziModel>? _vocabularies;
  @override
  List<HanziModel>? get vocabularies {
    final value = _vocabularies;
    if (value == null) return null;
    if (_vocabularies is EqualUnmodifiableListView) return _vocabularies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of LessonVocabularyModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LessonVocabularyModelCopyWith<_LessonVocabularyModel> get copyWith =>
      __$LessonVocabularyModelCopyWithImpl<_LessonVocabularyModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LessonVocabularyModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LessonVocabularyModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality()
                .equals(other._vocabularies, _vocabularies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title,
      const DeepCollectionEquality().hash(_vocabularies));

  @override
  String toString() {
    return 'LessonVocabularyModel(id: $id, title: $title, vocabularies: $vocabularies)';
  }
}

/// @nodoc
abstract mixin class _$LessonVocabularyModelCopyWith<$Res>
    implements $LessonVocabularyModelCopyWith<$Res> {
  factory _$LessonVocabularyModelCopyWith(_LessonVocabularyModel value,
          $Res Function(_LessonVocabularyModel) _then) =
      __$LessonVocabularyModelCopyWithImpl;
  @override
  @useResult
  $Res call({int? id, String? title, List<HanziModel>? vocabularies});
}

/// @nodoc
class __$LessonVocabularyModelCopyWithImpl<$Res>
    implements _$LessonVocabularyModelCopyWith<$Res> {
  __$LessonVocabularyModelCopyWithImpl(this._self, this._then);

  final _LessonVocabularyModel _self;
  final $Res Function(_LessonVocabularyModel) _then;

  /// Create a copy of LessonVocabularyModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? vocabularies = freezed,
  }) {
    return _then(_LessonVocabularyModel(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      vocabularies: freezed == vocabularies
          ? _self._vocabularies
          : vocabularies // ignore: cast_nullable_to_non_nullable
              as List<HanziModel>?,
    ));
  }
}

// dart format on
