// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocabulary_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VocabularyEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is VocabularyEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'VocabularyEvent()';
  }
}

/// @nodoc
class $VocabularyEventCopyWith<$Res> {
  $VocabularyEventCopyWith(
      VocabularyEvent _, $Res Function(VocabularyEvent) __);
}

/// Adds pattern-matching-related methods to [VocabularyEvent].
extension VocabularyEventPatterns on VocabularyEvent {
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
    TResult Function(AddNewVocabulary value)? addNewVocabulary,
    TResult Function(UpdateVocabulary value)? updateVocabulary,
    TResult Function(GetDetailVocabulary value)? getDetailVocabulary,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AddNewVocabulary() when addNewVocabulary != null:
        return addNewVocabulary(_that);
      case UpdateVocabulary() when updateVocabulary != null:
        return updateVocabulary(_that);
      case GetDetailVocabulary() when getDetailVocabulary != null:
        return getDetailVocabulary(_that);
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
    required TResult Function(AddNewVocabulary value) addNewVocabulary,
    required TResult Function(UpdateVocabulary value) updateVocabulary,
    required TResult Function(GetDetailVocabulary value) getDetailVocabulary,
  }) {
    final _that = this;
    switch (_that) {
      case AddNewVocabulary():
        return addNewVocabulary(_that);
      case UpdateVocabulary():
        return updateVocabulary(_that);
      case GetDetailVocabulary():
        return getDetailVocabulary(_that);
      case _:
        throw StateError('Unexpected subclass');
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
    TResult? Function(AddNewVocabulary value)? addNewVocabulary,
    TResult? Function(UpdateVocabulary value)? updateVocabulary,
    TResult? Function(GetDetailVocabulary value)? getDetailVocabulary,
  }) {
    final _that = this;
    switch (_that) {
      case AddNewVocabulary() when addNewVocabulary != null:
        return addNewVocabulary(_that);
      case UpdateVocabulary() when updateVocabulary != null:
        return updateVocabulary(_that);
      case GetDetailVocabulary() when getDetailVocabulary != null:
        return getDetailVocabulary(_that);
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
    TResult Function(File image, String pinyin, String liushuCategory,
            String radical, int strokeCount, String meaning)?
        addNewVocabulary,
    TResult Function(
            int id,
            File? image,
            String? oldImage,
            String? pinyin,
            String? liushuCategory,
            String? radical,
            int? strokeCount,
            String? meaning)?
        updateVocabulary,
    TResult Function(int id)? getDetailVocabulary,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AddNewVocabulary() when addNewVocabulary != null:
        return addNewVocabulary(_that.image, _that.pinyin, _that.liushuCategory,
            _that.radical, _that.strokeCount, _that.meaning);
      case UpdateVocabulary() when updateVocabulary != null:
        return updateVocabulary(
            _that.id,
            _that.image,
            _that.oldImage,
            _that.pinyin,
            _that.liushuCategory,
            _that.radical,
            _that.strokeCount,
            _that.meaning);
      case GetDetailVocabulary() when getDetailVocabulary != null:
        return getDetailVocabulary(_that.id);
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
    required TResult Function(File image, String pinyin, String liushuCategory,
            String radical, int strokeCount, String meaning)
        addNewVocabulary,
    required TResult Function(
            int id,
            File? image,
            String? oldImage,
            String? pinyin,
            String? liushuCategory,
            String? radical,
            int? strokeCount,
            String? meaning)
        updateVocabulary,
    required TResult Function(int id) getDetailVocabulary,
  }) {
    final _that = this;
    switch (_that) {
      case AddNewVocabulary():
        return addNewVocabulary(_that.image, _that.pinyin, _that.liushuCategory,
            _that.radical, _that.strokeCount, _that.meaning);
      case UpdateVocabulary():
        return updateVocabulary(
            _that.id,
            _that.image,
            _that.oldImage,
            _that.pinyin,
            _that.liushuCategory,
            _that.radical,
            _that.strokeCount,
            _that.meaning);
      case GetDetailVocabulary():
        return getDetailVocabulary(_that.id);
      case _:
        throw StateError('Unexpected subclass');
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
    TResult? Function(File image, String pinyin, String liushuCategory,
            String radical, int strokeCount, String meaning)?
        addNewVocabulary,
    TResult? Function(
            int id,
            File? image,
            String? oldImage,
            String? pinyin,
            String? liushuCategory,
            String? radical,
            int? strokeCount,
            String? meaning)?
        updateVocabulary,
    TResult? Function(int id)? getDetailVocabulary,
  }) {
    final _that = this;
    switch (_that) {
      case AddNewVocabulary() when addNewVocabulary != null:
        return addNewVocabulary(_that.image, _that.pinyin, _that.liushuCategory,
            _that.radical, _that.strokeCount, _that.meaning);
      case UpdateVocabulary() when updateVocabulary != null:
        return updateVocabulary(
            _that.id,
            _that.image,
            _that.oldImage,
            _that.pinyin,
            _that.liushuCategory,
            _that.radical,
            _that.strokeCount,
            _that.meaning);
      case GetDetailVocabulary() when getDetailVocabulary != null:
        return getDetailVocabulary(_that.id);
      case _:
        return null;
    }
  }
}

/// @nodoc

class AddNewVocabulary implements VocabularyEvent {
  const AddNewVocabulary(
      {required this.image,
      required this.pinyin,
      required this.liushuCategory,
      required this.radical,
      required this.strokeCount,
      required this.meaning});

  final File image;
  final String pinyin;
  final String liushuCategory;
  final String radical;
  final int strokeCount;
  final String meaning;

  /// Create a copy of VocabularyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddNewVocabularyCopyWith<AddNewVocabulary> get copyWith =>
      _$AddNewVocabularyCopyWithImpl<AddNewVocabulary>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddNewVocabulary &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.pinyin, pinyin) || other.pinyin == pinyin) &&
            (identical(other.liushuCategory, liushuCategory) ||
                other.liushuCategory == liushuCategory) &&
            (identical(other.radical, radical) || other.radical == radical) &&
            (identical(other.strokeCount, strokeCount) ||
                other.strokeCount == strokeCount) &&
            (identical(other.meaning, meaning) || other.meaning == meaning));
  }

  @override
  int get hashCode => Object.hash(runtimeType, image, pinyin, liushuCategory,
      radical, strokeCount, meaning);

  @override
  String toString() {
    return 'VocabularyEvent.addNewVocabulary(image: $image, pinyin: $pinyin, liushuCategory: $liushuCategory, radical: $radical, strokeCount: $strokeCount, meaning: $meaning)';
  }
}

/// @nodoc
abstract mixin class $AddNewVocabularyCopyWith<$Res>
    implements $VocabularyEventCopyWith<$Res> {
  factory $AddNewVocabularyCopyWith(
          AddNewVocabulary value, $Res Function(AddNewVocabulary) _then) =
      _$AddNewVocabularyCopyWithImpl;
  @useResult
  $Res call(
      {File image,
      String pinyin,
      String liushuCategory,
      String radical,
      int strokeCount,
      String meaning});
}

/// @nodoc
class _$AddNewVocabularyCopyWithImpl<$Res>
    implements $AddNewVocabularyCopyWith<$Res> {
  _$AddNewVocabularyCopyWithImpl(this._self, this._then);

  final AddNewVocabulary _self;
  final $Res Function(AddNewVocabulary) _then;

  /// Create a copy of VocabularyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? image = null,
    Object? pinyin = null,
    Object? liushuCategory = null,
    Object? radical = null,
    Object? strokeCount = null,
    Object? meaning = null,
  }) {
    return _then(AddNewVocabulary(
      image: null == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as File,
      pinyin: null == pinyin
          ? _self.pinyin
          : pinyin // ignore: cast_nullable_to_non_nullable
              as String,
      liushuCategory: null == liushuCategory
          ? _self.liushuCategory
          : liushuCategory // ignore: cast_nullable_to_non_nullable
              as String,
      radical: null == radical
          ? _self.radical
          : radical // ignore: cast_nullable_to_non_nullable
              as String,
      strokeCount: null == strokeCount
          ? _self.strokeCount
          : strokeCount // ignore: cast_nullable_to_non_nullable
              as int,
      meaning: null == meaning
          ? _self.meaning
          : meaning // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateVocabulary implements VocabularyEvent {
  const UpdateVocabulary(
      {required this.id,
      this.image,
      this.oldImage,
      this.pinyin,
      this.liushuCategory,
      this.radical,
      this.strokeCount,
      this.meaning});

  final int id;
  final File? image;
  final String? oldImage;
  final String? pinyin;
  final String? liushuCategory;
  final String? radical;
  final int? strokeCount;
  final String? meaning;

  /// Create a copy of VocabularyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateVocabularyCopyWith<UpdateVocabulary> get copyWith =>
      _$UpdateVocabularyCopyWithImpl<UpdateVocabulary>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateVocabulary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.oldImage, oldImage) ||
                other.oldImage == oldImage) &&
            (identical(other.pinyin, pinyin) || other.pinyin == pinyin) &&
            (identical(other.liushuCategory, liushuCategory) ||
                other.liushuCategory == liushuCategory) &&
            (identical(other.radical, radical) || other.radical == radical) &&
            (identical(other.strokeCount, strokeCount) ||
                other.strokeCount == strokeCount) &&
            (identical(other.meaning, meaning) || other.meaning == meaning));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, image, oldImage, pinyin,
      liushuCategory, radical, strokeCount, meaning);

  @override
  String toString() {
    return 'VocabularyEvent.updateVocabulary(id: $id, image: $image, oldImage: $oldImage, pinyin: $pinyin, liushuCategory: $liushuCategory, radical: $radical, strokeCount: $strokeCount, meaning: $meaning)';
  }
}

/// @nodoc
abstract mixin class $UpdateVocabularyCopyWith<$Res>
    implements $VocabularyEventCopyWith<$Res> {
  factory $UpdateVocabularyCopyWith(
          UpdateVocabulary value, $Res Function(UpdateVocabulary) _then) =
      _$UpdateVocabularyCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      File? image,
      String? oldImage,
      String? pinyin,
      String? liushuCategory,
      String? radical,
      int? strokeCount,
      String? meaning});
}

/// @nodoc
class _$UpdateVocabularyCopyWithImpl<$Res>
    implements $UpdateVocabularyCopyWith<$Res> {
  _$UpdateVocabularyCopyWithImpl(this._self, this._then);

  final UpdateVocabulary _self;
  final $Res Function(UpdateVocabulary) _then;

  /// Create a copy of VocabularyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? image = freezed,
    Object? oldImage = freezed,
    Object? pinyin = freezed,
    Object? liushuCategory = freezed,
    Object? radical = freezed,
    Object? strokeCount = freezed,
    Object? meaning = freezed,
  }) {
    return _then(UpdateVocabulary(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      image: freezed == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as File?,
      oldImage: freezed == oldImage
          ? _self.oldImage
          : oldImage // ignore: cast_nullable_to_non_nullable
              as String?,
      pinyin: freezed == pinyin
          ? _self.pinyin
          : pinyin // ignore: cast_nullable_to_non_nullable
              as String?,
      liushuCategory: freezed == liushuCategory
          ? _self.liushuCategory
          : liushuCategory // ignore: cast_nullable_to_non_nullable
              as String?,
      radical: freezed == radical
          ? _self.radical
          : radical // ignore: cast_nullable_to_non_nullable
              as String?,
      strokeCount: freezed == strokeCount
          ? _self.strokeCount
          : strokeCount // ignore: cast_nullable_to_non_nullable
              as int?,
      meaning: freezed == meaning
          ? _self.meaning
          : meaning // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class GetDetailVocabulary implements VocabularyEvent {
  const GetDetailVocabulary({required this.id});

  final int id;

  /// Create a copy of VocabularyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetDetailVocabularyCopyWith<GetDetailVocabulary> get copyWith =>
      _$GetDetailVocabularyCopyWithImpl<GetDetailVocabulary>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetDetailVocabulary &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'VocabularyEvent.getDetailVocabulary(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetDetailVocabularyCopyWith<$Res>
    implements $VocabularyEventCopyWith<$Res> {
  factory $GetDetailVocabularyCopyWith(
          GetDetailVocabulary value, $Res Function(GetDetailVocabulary) _then) =
      _$GetDetailVocabularyCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetDetailVocabularyCopyWithImpl<$Res>
    implements $GetDetailVocabularyCopyWith<$Res> {
  _$GetDetailVocabularyCopyWithImpl(this._self, this._then);

  final GetDetailVocabulary _self;
  final $Res Function(GetDetailVocabulary) _then;

  /// Create a copy of VocabularyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetDetailVocabulary(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$VocabularyState {
  bool get isLoading;
  bool get success;
  HanziEntity? get detailVocabulary;
  Failure? get failure;

  /// Create a copy of VocabularyState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VocabularyStateCopyWith<VocabularyState> get copyWith =>
      _$VocabularyStateCopyWithImpl<VocabularyState>(
          this as VocabularyState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VocabularyState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.detailVocabulary, detailVocabulary) ||
                other.detailVocabulary == detailVocabulary) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, success, detailVocabulary, failure);

  @override
  String toString() {
    return 'VocabularyState(isLoading: $isLoading, success: $success, detailVocabulary: $detailVocabulary, failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $VocabularyStateCopyWith<$Res> {
  factory $VocabularyStateCopyWith(
          VocabularyState value, $Res Function(VocabularyState) _then) =
      _$VocabularyStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool success,
      HanziEntity? detailVocabulary,
      Failure? failure});
}

/// @nodoc
class _$VocabularyStateCopyWithImpl<$Res>
    implements $VocabularyStateCopyWith<$Res> {
  _$VocabularyStateCopyWithImpl(this._self, this._then);

  final VocabularyState _self;
  final $Res Function(VocabularyState) _then;

  /// Create a copy of VocabularyState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? success = null,
    Object? detailVocabulary = freezed,
    Object? failure = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      success: null == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      detailVocabulary: freezed == detailVocabulary
          ? _self.detailVocabulary
          : detailVocabulary // ignore: cast_nullable_to_non_nullable
              as HanziEntity?,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VocabularyState].
extension VocabularyStatePatterns on VocabularyState {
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
    TResult Function(_VocabularyState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VocabularyState() when $default != null:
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
    TResult Function(_VocabularyState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VocabularyState():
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
    TResult? Function(_VocabularyState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VocabularyState() when $default != null:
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
    TResult Function(bool isLoading, bool success,
            HanziEntity? detailVocabulary, Failure? failure)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VocabularyState() when $default != null:
        return $default(_that.isLoading, _that.success, _that.detailVocabulary,
            _that.failure);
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
    TResult Function(bool isLoading, bool success,
            HanziEntity? detailVocabulary, Failure? failure)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VocabularyState():
        return $default(_that.isLoading, _that.success, _that.detailVocabulary,
            _that.failure);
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
    TResult? Function(bool isLoading, bool success,
            HanziEntity? detailVocabulary, Failure? failure)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VocabularyState() when $default != null:
        return $default(_that.isLoading, _that.success, _that.detailVocabulary,
            _that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VocabularyState implements VocabularyState {
  const _VocabularyState(
      {this.isLoading = false,
      this.success = false,
      this.detailVocabulary,
      this.failure});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool success;
  @override
  final HanziEntity? detailVocabulary;
  @override
  final Failure? failure;

  /// Create a copy of VocabularyState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VocabularyStateCopyWith<_VocabularyState> get copyWith =>
      __$VocabularyStateCopyWithImpl<_VocabularyState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VocabularyState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.detailVocabulary, detailVocabulary) ||
                other.detailVocabulary == detailVocabulary) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, success, detailVocabulary, failure);

  @override
  String toString() {
    return 'VocabularyState(isLoading: $isLoading, success: $success, detailVocabulary: $detailVocabulary, failure: $failure)';
  }
}

/// @nodoc
abstract mixin class _$VocabularyStateCopyWith<$Res>
    implements $VocabularyStateCopyWith<$Res> {
  factory _$VocabularyStateCopyWith(
          _VocabularyState value, $Res Function(_VocabularyState) _then) =
      __$VocabularyStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool success,
      HanziEntity? detailVocabulary,
      Failure? failure});
}

/// @nodoc
class __$VocabularyStateCopyWithImpl<$Res>
    implements _$VocabularyStateCopyWith<$Res> {
  __$VocabularyStateCopyWithImpl(this._self, this._then);

  final _VocabularyState _self;
  final $Res Function(_VocabularyState) _then;

  /// Create a copy of VocabularyState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? success = null,
    Object? detailVocabulary = freezed,
    Object? failure = freezed,
  }) {
    return _then(_VocabularyState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      success: null == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      detailVocabulary: freezed == detailVocabulary
          ? _self.detailVocabulary
          : detailVocabulary // ignore: cast_nullable_to_non_nullable
              as HanziEntity?,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
