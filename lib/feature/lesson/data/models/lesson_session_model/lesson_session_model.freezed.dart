// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_session_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonSessionModel {
  int? get id;
  String? get date;
  String? get start;
  String? get end;
  String? get status;
  String? get content;
  @JsonKey(name: 'student_qty')
  int? get studentQty;
  @JsonKey(name: 'present_students')
  int? get presentStudents;
  @JsonKey(name: 'absent_students')
  int? get absentStudents;
  ClassroomModel? get classroom;
  List<CourseLessonModel>? get lessons;
  @JsonKey(name: 'exercise_file')
  String? get exerciseFile;
  @JsonKey(name: 'video_file')
  String? get videoFile;
  String? get note;

  /// Create a copy of LessonSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LessonSessionModelCopyWith<LessonSessionModel> get copyWith =>
      _$LessonSessionModelCopyWithImpl<LessonSessionModel>(
          this as LessonSessionModel, _$identity);

  /// Serializes this LessonSessionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LessonSessionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.studentQty, studentQty) ||
                other.studentQty == studentQty) &&
            (identical(other.presentStudents, presentStudents) ||
                other.presentStudents == presentStudents) &&
            (identical(other.absentStudents, absentStudents) ||
                other.absentStudents == absentStudents) &&
            (identical(other.classroom, classroom) ||
                other.classroom == classroom) &&
            const DeepCollectionEquality().equals(other.lessons, lessons) &&
            (identical(other.exerciseFile, exerciseFile) ||
                other.exerciseFile == exerciseFile) &&
            (identical(other.videoFile, videoFile) ||
                other.videoFile == videoFile) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      date,
      start,
      end,
      status,
      content,
      studentQty,
      presentStudents,
      absentStudents,
      classroom,
      const DeepCollectionEquality().hash(lessons),
      exerciseFile,
      videoFile,
      note);

  @override
  String toString() {
    return 'LessonSessionModel(id: $id, date: $date, start: $start, end: $end, status: $status, content: $content, studentQty: $studentQty, presentStudents: $presentStudents, absentStudents: $absentStudents, classroom: $classroom, lessons: $lessons, exerciseFile: $exerciseFile, videoFile: $videoFile, note: $note)';
  }
}

/// @nodoc
abstract mixin class $LessonSessionModelCopyWith<$Res> {
  factory $LessonSessionModelCopyWith(
          LessonSessionModel value, $Res Function(LessonSessionModel) _then) =
      _$LessonSessionModelCopyWithImpl;
  @useResult
  $Res call(
      {int? id,
      String? date,
      String? start,
      String? end,
      String? status,
      String? content,
      @JsonKey(name: 'student_qty') int? studentQty,
      @JsonKey(name: 'present_students') int? presentStudents,
      @JsonKey(name: 'absent_students') int? absentStudents,
      ClassroomModel? classroom,
      List<CourseLessonModel>? lessons,
      @JsonKey(name: 'exercise_file') String? exerciseFile,
      @JsonKey(name: 'video_file') String? videoFile,
      String? note});

  $ClassroomModelCopyWith<$Res>? get classroom;
}

/// @nodoc
class _$LessonSessionModelCopyWithImpl<$Res>
    implements $LessonSessionModelCopyWith<$Res> {
  _$LessonSessionModelCopyWithImpl(this._self, this._then);

  final LessonSessionModel _self;
  final $Res Function(LessonSessionModel) _then;

  /// Create a copy of LessonSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? date = freezed,
    Object? start = freezed,
    Object? end = freezed,
    Object? status = freezed,
    Object? content = freezed,
    Object? studentQty = freezed,
    Object? presentStudents = freezed,
    Object? absentStudents = freezed,
    Object? classroom = freezed,
    Object? lessons = freezed,
    Object? exerciseFile = freezed,
    Object? videoFile = freezed,
    Object? note = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      date: freezed == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      start: freezed == start
          ? _self.start
          : start // ignore: cast_nullable_to_non_nullable
              as String?,
      end: freezed == end
          ? _self.end
          : end // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _self.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      studentQty: freezed == studentQty
          ? _self.studentQty
          : studentQty // ignore: cast_nullable_to_non_nullable
              as int?,
      presentStudents: freezed == presentStudents
          ? _self.presentStudents
          : presentStudents // ignore: cast_nullable_to_non_nullable
              as int?,
      absentStudents: freezed == absentStudents
          ? _self.absentStudents
          : absentStudents // ignore: cast_nullable_to_non_nullable
              as int?,
      classroom: freezed == classroom
          ? _self.classroom
          : classroom // ignore: cast_nullable_to_non_nullable
              as ClassroomModel?,
      lessons: freezed == lessons
          ? _self.lessons
          : lessons // ignore: cast_nullable_to_non_nullable
              as List<CourseLessonModel>?,
      exerciseFile: freezed == exerciseFile
          ? _self.exerciseFile
          : exerciseFile // ignore: cast_nullable_to_non_nullable
              as String?,
      videoFile: freezed == videoFile
          ? _self.videoFile
          : videoFile // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of LessonSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassroomModelCopyWith<$Res>? get classroom {
    if (_self.classroom == null) {
      return null;
    }

    return $ClassroomModelCopyWith<$Res>(_self.classroom!, (value) {
      return _then(_self.copyWith(classroom: value));
    });
  }
}

/// Adds pattern-matching-related methods to [LessonSessionModel].
extension LessonSessionModelPatterns on LessonSessionModel {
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
    TResult Function(_LessonSessionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LessonSessionModel() when $default != null:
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
    TResult Function(_LessonSessionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonSessionModel():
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
    TResult? Function(_LessonSessionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonSessionModel() when $default != null:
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
            String? date,
            String? start,
            String? end,
            String? status,
            String? content,
            @JsonKey(name: 'student_qty') int? studentQty,
            @JsonKey(name: 'present_students') int? presentStudents,
            @JsonKey(name: 'absent_students') int? absentStudents,
            ClassroomModel? classroom,
            List<CourseLessonModel>? lessons,
            @JsonKey(name: 'exercise_file') String? exerciseFile,
            @JsonKey(name: 'video_file') String? videoFile,
            String? note)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LessonSessionModel() when $default != null:
        return $default(
            _that.id,
            _that.date,
            _that.start,
            _that.end,
            _that.status,
            _that.content,
            _that.studentQty,
            _that.presentStudents,
            _that.absentStudents,
            _that.classroom,
            _that.lessons,
            _that.exerciseFile,
            _that.videoFile,
            _that.note);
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
            String? date,
            String? start,
            String? end,
            String? status,
            String? content,
            @JsonKey(name: 'student_qty') int? studentQty,
            @JsonKey(name: 'present_students') int? presentStudents,
            @JsonKey(name: 'absent_students') int? absentStudents,
            ClassroomModel? classroom,
            List<CourseLessonModel>? lessons,
            @JsonKey(name: 'exercise_file') String? exerciseFile,
            @JsonKey(name: 'video_file') String? videoFile,
            String? note)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonSessionModel():
        return $default(
            _that.id,
            _that.date,
            _that.start,
            _that.end,
            _that.status,
            _that.content,
            _that.studentQty,
            _that.presentStudents,
            _that.absentStudents,
            _that.classroom,
            _that.lessons,
            _that.exerciseFile,
            _that.videoFile,
            _that.note);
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
            String? date,
            String? start,
            String? end,
            String? status,
            String? content,
            @JsonKey(name: 'student_qty') int? studentQty,
            @JsonKey(name: 'present_students') int? presentStudents,
            @JsonKey(name: 'absent_students') int? absentStudents,
            ClassroomModel? classroom,
            List<CourseLessonModel>? lessons,
            @JsonKey(name: 'exercise_file') String? exerciseFile,
            @JsonKey(name: 'video_file') String? videoFile,
            String? note)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonSessionModel() when $default != null:
        return $default(
            _that.id,
            _that.date,
            _that.start,
            _that.end,
            _that.status,
            _that.content,
            _that.studentQty,
            _that.presentStudents,
            _that.absentStudents,
            _that.classroom,
            _that.lessons,
            _that.exerciseFile,
            _that.videoFile,
            _that.note);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LessonSessionModel implements LessonSessionModel {
  const _LessonSessionModel(
      {this.id,
      this.date,
      this.start,
      this.end,
      this.status,
      this.content,
      @JsonKey(name: 'student_qty') this.studentQty,
      @JsonKey(name: 'present_students') this.presentStudents,
      @JsonKey(name: 'absent_students') this.absentStudents,
      this.classroom,
      final List<CourseLessonModel>? lessons,
      @JsonKey(name: 'exercise_file') this.exerciseFile,
      @JsonKey(name: 'video_file') this.videoFile,
      this.note})
      : _lessons = lessons;
  factory _LessonSessionModel.fromJson(Map<String, dynamic> json) =>
      _$LessonSessionModelFromJson(json);

  @override
  final int? id;
  @override
  final String? date;
  @override
  final String? start;
  @override
  final String? end;
  @override
  final String? status;
  @override
  final String? content;
  @override
  @JsonKey(name: 'student_qty')
  final int? studentQty;
  @override
  @JsonKey(name: 'present_students')
  final int? presentStudents;
  @override
  @JsonKey(name: 'absent_students')
  final int? absentStudents;
  @override
  final ClassroomModel? classroom;
  final List<CourseLessonModel>? _lessons;
  @override
  List<CourseLessonModel>? get lessons {
    final value = _lessons;
    if (value == null) return null;
    if (_lessons is EqualUnmodifiableListView) return _lessons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'exercise_file')
  final String? exerciseFile;
  @override
  @JsonKey(name: 'video_file')
  final String? videoFile;
  @override
  final String? note;

  /// Create a copy of LessonSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LessonSessionModelCopyWith<_LessonSessionModel> get copyWith =>
      __$LessonSessionModelCopyWithImpl<_LessonSessionModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LessonSessionModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LessonSessionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.studentQty, studentQty) ||
                other.studentQty == studentQty) &&
            (identical(other.presentStudents, presentStudents) ||
                other.presentStudents == presentStudents) &&
            (identical(other.absentStudents, absentStudents) ||
                other.absentStudents == absentStudents) &&
            (identical(other.classroom, classroom) ||
                other.classroom == classroom) &&
            const DeepCollectionEquality().equals(other._lessons, _lessons) &&
            (identical(other.exerciseFile, exerciseFile) ||
                other.exerciseFile == exerciseFile) &&
            (identical(other.videoFile, videoFile) ||
                other.videoFile == videoFile) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      date,
      start,
      end,
      status,
      content,
      studentQty,
      presentStudents,
      absentStudents,
      classroom,
      const DeepCollectionEquality().hash(_lessons),
      exerciseFile,
      videoFile,
      note);

  @override
  String toString() {
    return 'LessonSessionModel(id: $id, date: $date, start: $start, end: $end, status: $status, content: $content, studentQty: $studentQty, presentStudents: $presentStudents, absentStudents: $absentStudents, classroom: $classroom, lessons: $lessons, exerciseFile: $exerciseFile, videoFile: $videoFile, note: $note)';
  }
}

/// @nodoc
abstract mixin class _$LessonSessionModelCopyWith<$Res>
    implements $LessonSessionModelCopyWith<$Res> {
  factory _$LessonSessionModelCopyWith(
          _LessonSessionModel value, $Res Function(_LessonSessionModel) _then) =
      __$LessonSessionModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id,
      String? date,
      String? start,
      String? end,
      String? status,
      String? content,
      @JsonKey(name: 'student_qty') int? studentQty,
      @JsonKey(name: 'present_students') int? presentStudents,
      @JsonKey(name: 'absent_students') int? absentStudents,
      ClassroomModel? classroom,
      List<CourseLessonModel>? lessons,
      @JsonKey(name: 'exercise_file') String? exerciseFile,
      @JsonKey(name: 'video_file') String? videoFile,
      String? note});

  @override
  $ClassroomModelCopyWith<$Res>? get classroom;
}

/// @nodoc
class __$LessonSessionModelCopyWithImpl<$Res>
    implements _$LessonSessionModelCopyWith<$Res> {
  __$LessonSessionModelCopyWithImpl(this._self, this._then);

  final _LessonSessionModel _self;
  final $Res Function(_LessonSessionModel) _then;

  /// Create a copy of LessonSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? date = freezed,
    Object? start = freezed,
    Object? end = freezed,
    Object? status = freezed,
    Object? content = freezed,
    Object? studentQty = freezed,
    Object? presentStudents = freezed,
    Object? absentStudents = freezed,
    Object? classroom = freezed,
    Object? lessons = freezed,
    Object? exerciseFile = freezed,
    Object? videoFile = freezed,
    Object? note = freezed,
  }) {
    return _then(_LessonSessionModel(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      date: freezed == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      start: freezed == start
          ? _self.start
          : start // ignore: cast_nullable_to_non_nullable
              as String?,
      end: freezed == end
          ? _self.end
          : end // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _self.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      studentQty: freezed == studentQty
          ? _self.studentQty
          : studentQty // ignore: cast_nullable_to_non_nullable
              as int?,
      presentStudents: freezed == presentStudents
          ? _self.presentStudents
          : presentStudents // ignore: cast_nullable_to_non_nullable
              as int?,
      absentStudents: freezed == absentStudents
          ? _self.absentStudents
          : absentStudents // ignore: cast_nullable_to_non_nullable
              as int?,
      classroom: freezed == classroom
          ? _self.classroom
          : classroom // ignore: cast_nullable_to_non_nullable
              as ClassroomModel?,
      lessons: freezed == lessons
          ? _self._lessons
          : lessons // ignore: cast_nullable_to_non_nullable
              as List<CourseLessonModel>?,
      exerciseFile: freezed == exerciseFile
          ? _self.exerciseFile
          : exerciseFile // ignore: cast_nullable_to_non_nullable
              as String?,
      videoFile: freezed == videoFile
          ? _self.videoFile
          : videoFile // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of LessonSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassroomModelCopyWith<$Res>? get classroom {
    if (_self.classroom == null) {
      return null;
    }

    return $ClassroomModelCopyWith<$Res>(_self.classroom!, (value) {
      return _then(_self.copyWith(classroom: value));
    });
  }
}

// dart format on
