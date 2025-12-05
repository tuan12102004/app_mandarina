// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_lesson_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CourseLessonEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CourseLessonEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CourseLessonEvent()';
  }
}

/// @nodoc
class $CourseLessonEventCopyWith<$Res> {
  $CourseLessonEventCopyWith(
      CourseLessonEvent _, $Res Function(CourseLessonEvent) __);
}

/// Adds pattern-matching-related methods to [CourseLessonEvent].
extension CourseLessonEventPatterns on CourseLessonEvent {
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
    TResult Function(GetAllCourseLesson value)? getAllCourseLesson,
    TResult Function(AddNewCourseLesson value)? addNewCourseLesson,
    TResult Function(UpdateCourseLesson value)? updateCourseLesson,
    TResult Function(GetDetailCourseLesson value)? getDetailCourseLesson,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetAllCourseLesson() when getAllCourseLesson != null:
        return getAllCourseLesson(_that);
      case AddNewCourseLesson() when addNewCourseLesson != null:
        return addNewCourseLesson(_that);
      case UpdateCourseLesson() when updateCourseLesson != null:
        return updateCourseLesson(_that);
      case GetDetailCourseLesson() when getDetailCourseLesson != null:
        return getDetailCourseLesson(_that);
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
    required TResult Function(GetAllCourseLesson value) getAllCourseLesson,
    required TResult Function(AddNewCourseLesson value) addNewCourseLesson,
    required TResult Function(UpdateCourseLesson value) updateCourseLesson,
    required TResult Function(GetDetailCourseLesson value)
        getDetailCourseLesson,
  }) {
    final _that = this;
    switch (_that) {
      case GetAllCourseLesson():
        return getAllCourseLesson(_that);
      case AddNewCourseLesson():
        return addNewCourseLesson(_that);
      case UpdateCourseLesson():
        return updateCourseLesson(_that);
      case GetDetailCourseLesson():
        return getDetailCourseLesson(_that);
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
    TResult? Function(GetAllCourseLesson value)? getAllCourseLesson,
    TResult? Function(AddNewCourseLesson value)? addNewCourseLesson,
    TResult? Function(UpdateCourseLesson value)? updateCourseLesson,
    TResult? Function(GetDetailCourseLesson value)? getDetailCourseLesson,
  }) {
    final _that = this;
    switch (_that) {
      case GetAllCourseLesson() when getAllCourseLesson != null:
        return getAllCourseLesson(_that);
      case AddNewCourseLesson() when addNewCourseLesson != null:
        return addNewCourseLesson(_that);
      case UpdateCourseLesson() when updateCourseLesson != null:
        return updateCourseLesson(_that);
      case GetDetailCourseLesson() when getDetailCourseLesson != null:
        return getDetailCourseLesson(_that);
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
    TResult Function()? getAllCourseLesson,
    TResult Function(String title, List<HanziEntity> vocabularyIds)?
        addNewCourseLesson,
    TResult Function(int id, String title, List<HanziEntity> vocabularyIds)?
        updateCourseLesson,
    TResult Function(int id)? getDetailCourseLesson,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetAllCourseLesson() when getAllCourseLesson != null:
        return getAllCourseLesson();
      case AddNewCourseLesson() when addNewCourseLesson != null:
        return addNewCourseLesson(_that.title, _that.vocabularyIds);
      case UpdateCourseLesson() when updateCourseLesson != null:
        return updateCourseLesson(_that.id, _that.title, _that.vocabularyIds);
      case GetDetailCourseLesson() when getDetailCourseLesson != null:
        return getDetailCourseLesson(_that.id);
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
    required TResult Function() getAllCourseLesson,
    required TResult Function(String title, List<HanziEntity> vocabularyIds)
        addNewCourseLesson,
    required TResult Function(
            int id, String title, List<HanziEntity> vocabularyIds)
        updateCourseLesson,
    required TResult Function(int id) getDetailCourseLesson,
  }) {
    final _that = this;
    switch (_that) {
      case GetAllCourseLesson():
        return getAllCourseLesson();
      case AddNewCourseLesson():
        return addNewCourseLesson(_that.title, _that.vocabularyIds);
      case UpdateCourseLesson():
        return updateCourseLesson(_that.id, _that.title, _that.vocabularyIds);
      case GetDetailCourseLesson():
        return getDetailCourseLesson(_that.id);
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
    TResult? Function()? getAllCourseLesson,
    TResult? Function(String title, List<HanziEntity> vocabularyIds)?
        addNewCourseLesson,
    TResult? Function(int id, String title, List<HanziEntity> vocabularyIds)?
        updateCourseLesson,
    TResult? Function(int id)? getDetailCourseLesson,
  }) {
    final _that = this;
    switch (_that) {
      case GetAllCourseLesson() when getAllCourseLesson != null:
        return getAllCourseLesson();
      case AddNewCourseLesson() when addNewCourseLesson != null:
        return addNewCourseLesson(_that.title, _that.vocabularyIds);
      case UpdateCourseLesson() when updateCourseLesson != null:
        return updateCourseLesson(_that.id, _that.title, _that.vocabularyIds);
      case GetDetailCourseLesson() when getDetailCourseLesson != null:
        return getDetailCourseLesson(_that.id);
      case _:
        return null;
    }
  }
}

/// @nodoc

class GetAllCourseLesson implements CourseLessonEvent {
  const GetAllCourseLesson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetAllCourseLesson);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CourseLessonEvent.getAllCourseLesson()';
  }
}

/// @nodoc

class AddNewCourseLesson implements CourseLessonEvent {
  const AddNewCourseLesson(
      {required this.title, required final List<HanziEntity> vocabularyIds})
      : _vocabularyIds = vocabularyIds;

  final String title;
  final List<HanziEntity> _vocabularyIds;
  List<HanziEntity> get vocabularyIds {
    if (_vocabularyIds is EqualUnmodifiableListView) return _vocabularyIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vocabularyIds);
  }

  /// Create a copy of CourseLessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddNewCourseLessonCopyWith<AddNewCourseLesson> get copyWith =>
      _$AddNewCourseLessonCopyWithImpl<AddNewCourseLesson>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddNewCourseLesson &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality()
                .equals(other._vocabularyIds, _vocabularyIds));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, title, const DeepCollectionEquality().hash(_vocabularyIds));

  @override
  String toString() {
    return 'CourseLessonEvent.addNewCourseLesson(title: $title, vocabularyIds: $vocabularyIds)';
  }
}

/// @nodoc
abstract mixin class $AddNewCourseLessonCopyWith<$Res>
    implements $CourseLessonEventCopyWith<$Res> {
  factory $AddNewCourseLessonCopyWith(
          AddNewCourseLesson value, $Res Function(AddNewCourseLesson) _then) =
      _$AddNewCourseLessonCopyWithImpl;
  @useResult
  $Res call({String title, List<HanziEntity> vocabularyIds});
}

/// @nodoc
class _$AddNewCourseLessonCopyWithImpl<$Res>
    implements $AddNewCourseLessonCopyWith<$Res> {
  _$AddNewCourseLessonCopyWithImpl(this._self, this._then);

  final AddNewCourseLesson _self;
  final $Res Function(AddNewCourseLesson) _then;

  /// Create a copy of CourseLessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? title = null,
    Object? vocabularyIds = null,
  }) {
    return _then(AddNewCourseLesson(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      vocabularyIds: null == vocabularyIds
          ? _self._vocabularyIds
          : vocabularyIds // ignore: cast_nullable_to_non_nullable
              as List<HanziEntity>,
    ));
  }
}

/// @nodoc

class UpdateCourseLesson implements CourseLessonEvent {
  const UpdateCourseLesson(
      {required this.id,
      required this.title,
      required final List<HanziEntity> vocabularyIds})
      : _vocabularyIds = vocabularyIds;

  final int id;
  final String title;
  final List<HanziEntity> _vocabularyIds;
  List<HanziEntity> get vocabularyIds {
    if (_vocabularyIds is EqualUnmodifiableListView) return _vocabularyIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vocabularyIds);
  }

  /// Create a copy of CourseLessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCourseLessonCopyWith<UpdateCourseLesson> get copyWith =>
      _$UpdateCourseLessonCopyWithImpl<UpdateCourseLesson>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCourseLesson &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality()
                .equals(other._vocabularyIds, _vocabularyIds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, title,
      const DeepCollectionEquality().hash(_vocabularyIds));

  @override
  String toString() {
    return 'CourseLessonEvent.updateCourseLesson(id: $id, title: $title, vocabularyIds: $vocabularyIds)';
  }
}

/// @nodoc
abstract mixin class $UpdateCourseLessonCopyWith<$Res>
    implements $CourseLessonEventCopyWith<$Res> {
  factory $UpdateCourseLessonCopyWith(
          UpdateCourseLesson value, $Res Function(UpdateCourseLesson) _then) =
      _$UpdateCourseLessonCopyWithImpl;
  @useResult
  $Res call({int id, String title, List<HanziEntity> vocabularyIds});
}

/// @nodoc
class _$UpdateCourseLessonCopyWithImpl<$Res>
    implements $UpdateCourseLessonCopyWith<$Res> {
  _$UpdateCourseLessonCopyWithImpl(this._self, this._then);

  final UpdateCourseLesson _self;
  final $Res Function(UpdateCourseLesson) _then;

  /// Create a copy of CourseLessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? vocabularyIds = null,
  }) {
    return _then(UpdateCourseLesson(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      vocabularyIds: null == vocabularyIds
          ? _self._vocabularyIds
          : vocabularyIds // ignore: cast_nullable_to_non_nullable
              as List<HanziEntity>,
    ));
  }
}

/// @nodoc

class GetDetailCourseLesson implements CourseLessonEvent {
  const GetDetailCourseLesson({required this.id});

  final int id;

  /// Create a copy of CourseLessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetDetailCourseLessonCopyWith<GetDetailCourseLesson> get copyWith =>
      _$GetDetailCourseLessonCopyWithImpl<GetDetailCourseLesson>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetDetailCourseLesson &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CourseLessonEvent.getDetailCourseLesson(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetDetailCourseLessonCopyWith<$Res>
    implements $CourseLessonEventCopyWith<$Res> {
  factory $GetDetailCourseLessonCopyWith(GetDetailCourseLesson value,
          $Res Function(GetDetailCourseLesson) _then) =
      _$GetDetailCourseLessonCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetDetailCourseLessonCopyWithImpl<$Res>
    implements $GetDetailCourseLessonCopyWith<$Res> {
  _$GetDetailCourseLessonCopyWithImpl(this._self, this._then);

  final GetDetailCourseLesson _self;
  final $Res Function(GetDetailCourseLesson) _then;

  /// Create a copy of CourseLessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetDetailCourseLesson(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$CourseLessonState {
  bool get isLoading;
  List<CourseLessonEntity> get courseLessonList;
  CourseLessonEntity? get detailCourseLesson;
  Failure? get failure;
  bool get success;

  /// Create a copy of CourseLessonState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseLessonStateCopyWith<CourseLessonState> get copyWith =>
      _$CourseLessonStateCopyWithImpl<CourseLessonState>(
          this as CourseLessonState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CourseLessonState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality()
                .equals(other.courseLessonList, courseLessonList) &&
            (identical(other.detailCourseLesson, detailCourseLesson) ||
                other.detailCourseLesson == detailCourseLesson) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.success, success) || other.success == success));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      const DeepCollectionEquality().hash(courseLessonList),
      detailCourseLesson,
      failure,
      success);

  @override
  String toString() {
    return 'CourseLessonState(isLoading: $isLoading, courseLessonList: $courseLessonList, detailCourseLesson: $detailCourseLesson, failure: $failure, success: $success)';
  }
}

/// @nodoc
abstract mixin class $CourseLessonStateCopyWith<$Res> {
  factory $CourseLessonStateCopyWith(
          CourseLessonState value, $Res Function(CourseLessonState) _then) =
      _$CourseLessonStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      List<CourseLessonEntity> courseLessonList,
      CourseLessonEntity? detailCourseLesson,
      Failure? failure,
      bool success});
}

/// @nodoc
class _$CourseLessonStateCopyWithImpl<$Res>
    implements $CourseLessonStateCopyWith<$Res> {
  _$CourseLessonStateCopyWithImpl(this._self, this._then);

  final CourseLessonState _self;
  final $Res Function(CourseLessonState) _then;

  /// Create a copy of CourseLessonState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? courseLessonList = null,
    Object? detailCourseLesson = freezed,
    Object? failure = freezed,
    Object? success = null,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      courseLessonList: null == courseLessonList
          ? _self.courseLessonList
          : courseLessonList // ignore: cast_nullable_to_non_nullable
              as List<CourseLessonEntity>,
      detailCourseLesson: freezed == detailCourseLesson
          ? _self.detailCourseLesson
          : detailCourseLesson // ignore: cast_nullable_to_non_nullable
              as CourseLessonEntity?,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      success: null == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [CourseLessonState].
extension CourseLessonStatePatterns on CourseLessonState {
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
    TResult Function(_CourseLessonState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CourseLessonState() when $default != null:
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
    TResult Function(_CourseLessonState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseLessonState():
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
    TResult? Function(_CourseLessonState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseLessonState() when $default != null:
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
            bool isLoading,
            List<CourseLessonEntity> courseLessonList,
            CourseLessonEntity? detailCourseLesson,
            Failure? failure,
            bool success)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CourseLessonState() when $default != null:
        return $default(_that.isLoading, _that.courseLessonList,
            _that.detailCourseLesson, _that.failure, _that.success);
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
            bool isLoading,
            List<CourseLessonEntity> courseLessonList,
            CourseLessonEntity? detailCourseLesson,
            Failure? failure,
            bool success)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseLessonState():
        return $default(_that.isLoading, _that.courseLessonList,
            _that.detailCourseLesson, _that.failure, _that.success);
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
            bool isLoading,
            List<CourseLessonEntity> courseLessonList,
            CourseLessonEntity? detailCourseLesson,
            Failure? failure,
            bool success)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseLessonState() when $default != null:
        return $default(_that.isLoading, _that.courseLessonList,
            _that.detailCourseLesson, _that.failure, _that.success);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CourseLessonState implements CourseLessonState {
  const _CourseLessonState(
      {this.isLoading = false,
      final List<CourseLessonEntity> courseLessonList = const [],
      this.detailCourseLesson,
      this.failure,
      this.success = false})
      : _courseLessonList = courseLessonList;

  @override
  @JsonKey()
  final bool isLoading;
  final List<CourseLessonEntity> _courseLessonList;
  @override
  @JsonKey()
  List<CourseLessonEntity> get courseLessonList {
    if (_courseLessonList is EqualUnmodifiableListView)
      return _courseLessonList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courseLessonList);
  }

  @override
  final CourseLessonEntity? detailCourseLesson;
  @override
  final Failure? failure;
  @override
  @JsonKey()
  final bool success;

  /// Create a copy of CourseLessonState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CourseLessonStateCopyWith<_CourseLessonState> get copyWith =>
      __$CourseLessonStateCopyWithImpl<_CourseLessonState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CourseLessonState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality()
                .equals(other._courseLessonList, _courseLessonList) &&
            (identical(other.detailCourseLesson, detailCourseLesson) ||
                other.detailCourseLesson == detailCourseLesson) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.success, success) || other.success == success));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      const DeepCollectionEquality().hash(_courseLessonList),
      detailCourseLesson,
      failure,
      success);

  @override
  String toString() {
    return 'CourseLessonState(isLoading: $isLoading, courseLessonList: $courseLessonList, detailCourseLesson: $detailCourseLesson, failure: $failure, success: $success)';
  }
}

/// @nodoc
abstract mixin class _$CourseLessonStateCopyWith<$Res>
    implements $CourseLessonStateCopyWith<$Res> {
  factory _$CourseLessonStateCopyWith(
          _CourseLessonState value, $Res Function(_CourseLessonState) _then) =
      __$CourseLessonStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      List<CourseLessonEntity> courseLessonList,
      CourseLessonEntity? detailCourseLesson,
      Failure? failure,
      bool success});
}

/// @nodoc
class __$CourseLessonStateCopyWithImpl<$Res>
    implements _$CourseLessonStateCopyWith<$Res> {
  __$CourseLessonStateCopyWithImpl(this._self, this._then);

  final _CourseLessonState _self;
  final $Res Function(_CourseLessonState) _then;

  /// Create a copy of CourseLessonState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? courseLessonList = null,
    Object? detailCourseLesson = freezed,
    Object? failure = freezed,
    Object? success = null,
  }) {
    return _then(_CourseLessonState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      courseLessonList: null == courseLessonList
          ? _self._courseLessonList
          : courseLessonList // ignore: cast_nullable_to_non_nullable
              as List<CourseLessonEntity>,
      detailCourseLesson: freezed == detailCourseLesson
          ? _self.detailCourseLesson
          : detailCourseLesson // ignore: cast_nullable_to_non_nullable
              as CourseLessonEntity?,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      success: null == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
