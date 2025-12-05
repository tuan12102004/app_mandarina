// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hanzi_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HanziModel {
  int? get id;
  String? get image;
  String? get meaning;
  @JsonKey(name: 'stroke_count')
  int? get strokeCount;
  String? get pinyin;
  String? get radical;
  @JsonKey(name: 'liushu_category')
  String? get liushuCategory;
  @JsonKey(name: 'created_by')
  String? get createdBy;

  /// Create a copy of HanziModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HanziModelCopyWith<HanziModel> get copyWith =>
      _$HanziModelCopyWithImpl<HanziModel>(this as HanziModel, _$identity);

  /// Serializes this HanziModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HanziModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.meaning, meaning) || other.meaning == meaning) &&
            (identical(other.strokeCount, strokeCount) ||
                other.strokeCount == strokeCount) &&
            (identical(other.pinyin, pinyin) || other.pinyin == pinyin) &&
            (identical(other.radical, radical) || other.radical == radical) &&
            (identical(other.liushuCategory, liushuCategory) ||
                other.liushuCategory == liushuCategory) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, image, meaning, strokeCount,
      pinyin, radical, liushuCategory, createdBy);

  @override
  String toString() {
    return 'HanziModel(id: $id, image: $image, meaning: $meaning, strokeCount: $strokeCount, pinyin: $pinyin, radical: $radical, liushuCategory: $liushuCategory, createdBy: $createdBy)';
  }
}

/// @nodoc
abstract mixin class $HanziModelCopyWith<$Res> {
  factory $HanziModelCopyWith(
          HanziModel value, $Res Function(HanziModel) _then) =
      _$HanziModelCopyWithImpl;
  @useResult
  $Res call(
      {int? id,
      String? image,
      String? meaning,
      @JsonKey(name: 'stroke_count') int? strokeCount,
      String? pinyin,
      String? radical,
      @JsonKey(name: 'liushu_category') String? liushuCategory,
      @JsonKey(name: 'created_by') String? createdBy});
}

/// @nodoc
class _$HanziModelCopyWithImpl<$Res> implements $HanziModelCopyWith<$Res> {
  _$HanziModelCopyWithImpl(this._self, this._then);

  final HanziModel _self;
  final $Res Function(HanziModel) _then;

  /// Create a copy of HanziModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? image = freezed,
    Object? meaning = freezed,
    Object? strokeCount = freezed,
    Object? pinyin = freezed,
    Object? radical = freezed,
    Object? liushuCategory = freezed,
    Object? createdBy = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      image: freezed == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      meaning: freezed == meaning
          ? _self.meaning
          : meaning // ignore: cast_nullable_to_non_nullable
              as String?,
      strokeCount: freezed == strokeCount
          ? _self.strokeCount
          : strokeCount // ignore: cast_nullable_to_non_nullable
              as int?,
      pinyin: freezed == pinyin
          ? _self.pinyin
          : pinyin // ignore: cast_nullable_to_non_nullable
              as String?,
      radical: freezed == radical
          ? _self.radical
          : radical // ignore: cast_nullable_to_non_nullable
              as String?,
      liushuCategory: freezed == liushuCategory
          ? _self.liushuCategory
          : liushuCategory // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [HanziModel].
extension HanziModelPatterns on HanziModel {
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
    TResult Function(_HanziModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HanziModel() when $default != null:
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
    TResult Function(_HanziModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HanziModel():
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
    TResult? Function(_HanziModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HanziModel() when $default != null:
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
            String? image,
            String? meaning,
            @JsonKey(name: 'stroke_count') int? strokeCount,
            String? pinyin,
            String? radical,
            @JsonKey(name: 'liushu_category') String? liushuCategory,
            @JsonKey(name: 'created_by') String? createdBy)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HanziModel() when $default != null:
        return $default(_that.id, _that.image, _that.meaning, _that.strokeCount,
            _that.pinyin, _that.radical, _that.liushuCategory, _that.createdBy);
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
            String? image,
            String? meaning,
            @JsonKey(name: 'stroke_count') int? strokeCount,
            String? pinyin,
            String? radical,
            @JsonKey(name: 'liushu_category') String? liushuCategory,
            @JsonKey(name: 'created_by') String? createdBy)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HanziModel():
        return $default(_that.id, _that.image, _that.meaning, _that.strokeCount,
            _that.pinyin, _that.radical, _that.liushuCategory, _that.createdBy);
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
            String? image,
            String? meaning,
            @JsonKey(name: 'stroke_count') int? strokeCount,
            String? pinyin,
            String? radical,
            @JsonKey(name: 'liushu_category') String? liushuCategory,
            @JsonKey(name: 'created_by') String? createdBy)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HanziModel() when $default != null:
        return $default(_that.id, _that.image, _that.meaning, _that.strokeCount,
            _that.pinyin, _that.radical, _that.liushuCategory, _that.createdBy);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _HanziModel implements HanziModel {
  const _HanziModel(
      {this.id,
      this.image,
      this.meaning,
      @JsonKey(name: 'stroke_count') this.strokeCount,
      this.pinyin,
      this.radical,
      @JsonKey(name: 'liushu_category') this.liushuCategory,
      @JsonKey(name: 'created_by') this.createdBy});
  factory _HanziModel.fromJson(Map<String, dynamic> json) =>
      _$HanziModelFromJson(json);

  @override
  final int? id;
  @override
  final String? image;
  @override
  final String? meaning;
  @override
  @JsonKey(name: 'stroke_count')
  final int? strokeCount;
  @override
  final String? pinyin;
  @override
  final String? radical;
  @override
  @JsonKey(name: 'liushu_category')
  final String? liushuCategory;
  @override
  @JsonKey(name: 'created_by')
  final String? createdBy;

  /// Create a copy of HanziModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HanziModelCopyWith<_HanziModel> get copyWith =>
      __$HanziModelCopyWithImpl<_HanziModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HanziModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HanziModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.meaning, meaning) || other.meaning == meaning) &&
            (identical(other.strokeCount, strokeCount) ||
                other.strokeCount == strokeCount) &&
            (identical(other.pinyin, pinyin) || other.pinyin == pinyin) &&
            (identical(other.radical, radical) || other.radical == radical) &&
            (identical(other.liushuCategory, liushuCategory) ||
                other.liushuCategory == liushuCategory) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, image, meaning, strokeCount,
      pinyin, radical, liushuCategory, createdBy);

  @override
  String toString() {
    return 'HanziModel(id: $id, image: $image, meaning: $meaning, strokeCount: $strokeCount, pinyin: $pinyin, radical: $radical, liushuCategory: $liushuCategory, createdBy: $createdBy)';
  }
}

/// @nodoc
abstract mixin class _$HanziModelCopyWith<$Res>
    implements $HanziModelCopyWith<$Res> {
  factory _$HanziModelCopyWith(
          _HanziModel value, $Res Function(_HanziModel) _then) =
      __$HanziModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id,
      String? image,
      String? meaning,
      @JsonKey(name: 'stroke_count') int? strokeCount,
      String? pinyin,
      String? radical,
      @JsonKey(name: 'liushu_category') String? liushuCategory,
      @JsonKey(name: 'created_by') String? createdBy});
}

/// @nodoc
class __$HanziModelCopyWithImpl<$Res> implements _$HanziModelCopyWith<$Res> {
  __$HanziModelCopyWithImpl(this._self, this._then);

  final _HanziModel _self;
  final $Res Function(_HanziModel) _then;

  /// Create a copy of HanziModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? image = freezed,
    Object? meaning = freezed,
    Object? strokeCount = freezed,
    Object? pinyin = freezed,
    Object? radical = freezed,
    Object? liushuCategory = freezed,
    Object? createdBy = freezed,
  }) {
    return _then(_HanziModel(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      image: freezed == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      meaning: freezed == meaning
          ? _self.meaning
          : meaning // ignore: cast_nullable_to_non_nullable
              as String?,
      strokeCount: freezed == strokeCount
          ? _self.strokeCount
          : strokeCount // ignore: cast_nullable_to_non_nullable
              as int?,
      pinyin: freezed == pinyin
          ? _self.pinyin
          : pinyin // ignore: cast_nullable_to_non_nullable
              as String?,
      radical: freezed == radical
          ? _self.radical
          : radical // ignore: cast_nullable_to_non_nullable
              as String?,
      liushuCategory: freezed == liushuCategory
          ? _self.liushuCategory
          : liushuCategory // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
