// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LessonEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LessonEvent()';
  }
}

/// @nodoc
class $LessonEventCopyWith<$Res> {
  $LessonEventCopyWith(LessonEvent _, $Res Function(LessonEvent) __);
}

/// Adds pattern-matching-related methods to [LessonEvent].
extension LessonEventPatterns on LessonEvent {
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
    TResult Function(GetTodayClass value)? getTodayClass,
    TResult Function(GetAllCompletedClass value)? getAllCompletedClass,
    TResult Function(GetAllStudent value)? getAllStudent,
    TResult Function(SaveAttendance value)? saveAttendance,
    TResult Function(UpdateLesson value)? updateLesson,
    TResult Function(GetDetailLesson value)? getDetailLesson,
    TResult Function(GetWeeklyClassroomStats value)? getWeeklyClassroomStats,
    TResult Function(UpdateClassStatus value)? updateClassStatus,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetTodayClass() when getTodayClass != null:
        return getTodayClass(_that);
      case GetAllCompletedClass() when getAllCompletedClass != null:
        return getAllCompletedClass(_that);
      case GetAllStudent() when getAllStudent != null:
        return getAllStudent(_that);
      case SaveAttendance() when saveAttendance != null:
        return saveAttendance(_that);
      case UpdateLesson() when updateLesson != null:
        return updateLesson(_that);
      case GetDetailLesson() when getDetailLesson != null:
        return getDetailLesson(_that);
      case GetWeeklyClassroomStats() when getWeeklyClassroomStats != null:
        return getWeeklyClassroomStats(_that);
      case UpdateClassStatus() when updateClassStatus != null:
        return updateClassStatus(_that);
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
    required TResult Function(GetTodayClass value) getTodayClass,
    required TResult Function(GetAllCompletedClass value) getAllCompletedClass,
    required TResult Function(GetAllStudent value) getAllStudent,
    required TResult Function(SaveAttendance value) saveAttendance,
    required TResult Function(UpdateLesson value) updateLesson,
    required TResult Function(GetDetailLesson value) getDetailLesson,
    required TResult Function(GetWeeklyClassroomStats value)
        getWeeklyClassroomStats,
    required TResult Function(UpdateClassStatus value) updateClassStatus,
  }) {
    final _that = this;
    switch (_that) {
      case GetTodayClass():
        return getTodayClass(_that);
      case GetAllCompletedClass():
        return getAllCompletedClass(_that);
      case GetAllStudent():
        return getAllStudent(_that);
      case SaveAttendance():
        return saveAttendance(_that);
      case UpdateLesson():
        return updateLesson(_that);
      case GetDetailLesson():
        return getDetailLesson(_that);
      case GetWeeklyClassroomStats():
        return getWeeklyClassroomStats(_that);
      case UpdateClassStatus():
        return updateClassStatus(_that);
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
    TResult? Function(GetTodayClass value)? getTodayClass,
    TResult? Function(GetAllCompletedClass value)? getAllCompletedClass,
    TResult? Function(GetAllStudent value)? getAllStudent,
    TResult? Function(SaveAttendance value)? saveAttendance,
    TResult? Function(UpdateLesson value)? updateLesson,
    TResult? Function(GetDetailLesson value)? getDetailLesson,
    TResult? Function(GetWeeklyClassroomStats value)? getWeeklyClassroomStats,
    TResult? Function(UpdateClassStatus value)? updateClassStatus,
  }) {
    final _that = this;
    switch (_that) {
      case GetTodayClass() when getTodayClass != null:
        return getTodayClass(_that);
      case GetAllCompletedClass() when getAllCompletedClass != null:
        return getAllCompletedClass(_that);
      case GetAllStudent() when getAllStudent != null:
        return getAllStudent(_that);
      case SaveAttendance() when saveAttendance != null:
        return saveAttendance(_that);
      case UpdateLesson() when updateLesson != null:
        return updateLesson(_that);
      case GetDetailLesson() when getDetailLesson != null:
        return getDetailLesson(_that);
      case GetWeeklyClassroomStats() when getWeeklyClassroomStats != null:
        return getWeeklyClassroomStats(_that);
      case UpdateClassStatus() when updateClassStatus != null:
        return updateClassStatus(_that);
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
    TResult Function(String date)? getTodayClass,
    TResult Function()? getAllCompletedClass,
    TResult Function(String? status, String? search, int id)? getAllStudent,
    TResult Function(int classId, List<AttendanceStudentEntity> students)?
        saveAttendance,
    TResult Function(int lessonId, String? exerciseFileName,
            String? videoFileName, String? note, List<LessonEntity>? lessonIds)?
        updateLesson,
    TResult Function(int id)? getDetailLesson,
    TResult Function()? getWeeklyClassroomStats,
    TResult Function(int lessonId, String status)? updateClassStatus,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetTodayClass() when getTodayClass != null:
        return getTodayClass(_that.date);
      case GetAllCompletedClass() when getAllCompletedClass != null:
        return getAllCompletedClass();
      case GetAllStudent() when getAllStudent != null:
        return getAllStudent(_that.status, _that.search, _that.id);
      case SaveAttendance() when saveAttendance != null:
        return saveAttendance(_that.classId, _that.students);
      case UpdateLesson() when updateLesson != null:
        return updateLesson(_that.lessonId, _that.exerciseFileName,
            _that.videoFileName, _that.note, _that.lessonIds);
      case GetDetailLesson() when getDetailLesson != null:
        return getDetailLesson(_that.id);
      case GetWeeklyClassroomStats() when getWeeklyClassroomStats != null:
        return getWeeklyClassroomStats();
      case UpdateClassStatus() when updateClassStatus != null:
        return updateClassStatus(_that.lessonId, _that.status);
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
    required TResult Function(String date) getTodayClass,
    required TResult Function() getAllCompletedClass,
    required TResult Function(String? status, String? search, int id)
        getAllStudent,
    required TResult Function(
            int classId, List<AttendanceStudentEntity> students)
        saveAttendance,
    required TResult Function(int lessonId, String? exerciseFileName,
            String? videoFileName, String? note, List<LessonEntity>? lessonIds)
        updateLesson,
    required TResult Function(int id) getDetailLesson,
    required TResult Function() getWeeklyClassroomStats,
    required TResult Function(int lessonId, String status) updateClassStatus,
  }) {
    final _that = this;
    switch (_that) {
      case GetTodayClass():
        return getTodayClass(_that.date);
      case GetAllCompletedClass():
        return getAllCompletedClass();
      case GetAllStudent():
        return getAllStudent(_that.status, _that.search, _that.id);
      case SaveAttendance():
        return saveAttendance(_that.classId, _that.students);
      case UpdateLesson():
        return updateLesson(_that.lessonId, _that.exerciseFileName,
            _that.videoFileName, _that.note, _that.lessonIds);
      case GetDetailLesson():
        return getDetailLesson(_that.id);
      case GetWeeklyClassroomStats():
        return getWeeklyClassroomStats();
      case UpdateClassStatus():
        return updateClassStatus(_that.lessonId, _that.status);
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
    TResult? Function(String date)? getTodayClass,
    TResult? Function()? getAllCompletedClass,
    TResult? Function(String? status, String? search, int id)? getAllStudent,
    TResult? Function(int classId, List<AttendanceStudentEntity> students)?
        saveAttendance,
    TResult? Function(int lessonId, String? exerciseFileName,
            String? videoFileName, String? note, List<LessonEntity>? lessonIds)?
        updateLesson,
    TResult? Function(int id)? getDetailLesson,
    TResult? Function()? getWeeklyClassroomStats,
    TResult? Function(int lessonId, String status)? updateClassStatus,
  }) {
    final _that = this;
    switch (_that) {
      case GetTodayClass() when getTodayClass != null:
        return getTodayClass(_that.date);
      case GetAllCompletedClass() when getAllCompletedClass != null:
        return getAllCompletedClass();
      case GetAllStudent() when getAllStudent != null:
        return getAllStudent(_that.status, _that.search, _that.id);
      case SaveAttendance() when saveAttendance != null:
        return saveAttendance(_that.classId, _that.students);
      case UpdateLesson() when updateLesson != null:
        return updateLesson(_that.lessonId, _that.exerciseFileName,
            _that.videoFileName, _that.note, _that.lessonIds);
      case GetDetailLesson() when getDetailLesson != null:
        return getDetailLesson(_that.id);
      case GetWeeklyClassroomStats() when getWeeklyClassroomStats != null:
        return getWeeklyClassroomStats();
      case UpdateClassStatus() when updateClassStatus != null:
        return updateClassStatus(_that.lessonId, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class GetTodayClass implements LessonEvent {
  const GetTodayClass({required this.date});

  final String date;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetTodayClassCopyWith<GetTodayClass> get copyWith =>
      _$GetTodayClassCopyWithImpl<GetTodayClass>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetTodayClass &&
            (identical(other.date, date) || other.date == date));
  }

  @override
  int get hashCode => Object.hash(runtimeType, date);

  @override
  String toString() {
    return 'LessonEvent.getTodayClass(date: $date)';
  }
}

/// @nodoc
abstract mixin class $GetTodayClassCopyWith<$Res>
    implements $LessonEventCopyWith<$Res> {
  factory $GetTodayClassCopyWith(
          GetTodayClass value, $Res Function(GetTodayClass) _then) =
      _$GetTodayClassCopyWithImpl;
  @useResult
  $Res call({String date});
}

/// @nodoc
class _$GetTodayClassCopyWithImpl<$Res>
    implements $GetTodayClassCopyWith<$Res> {
  _$GetTodayClassCopyWithImpl(this._self, this._then);

  final GetTodayClass _self;
  final $Res Function(GetTodayClass) _then;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
  }) {
    return _then(GetTodayClass(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class GetAllCompletedClass implements LessonEvent {
  const GetAllCompletedClass();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetAllCompletedClass);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LessonEvent.getAllCompletedClass()';
  }
}

/// @nodoc

class GetAllStudent implements LessonEvent {
  const GetAllStudent(
      {required this.status, required this.search, required this.id});

  final String? status;
  final String? search;
  final int id;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetAllStudentCopyWith<GetAllStudent> get copyWith =>
      _$GetAllStudentCopyWithImpl<GetAllStudent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetAllStudent &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, search, id);

  @override
  String toString() {
    return 'LessonEvent.getAllStudent(status: $status, search: $search, id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetAllStudentCopyWith<$Res>
    implements $LessonEventCopyWith<$Res> {
  factory $GetAllStudentCopyWith(
          GetAllStudent value, $Res Function(GetAllStudent) _then) =
      _$GetAllStudentCopyWithImpl;
  @useResult
  $Res call({String? status, String? search, int id});
}

/// @nodoc
class _$GetAllStudentCopyWithImpl<$Res>
    implements $GetAllStudentCopyWith<$Res> {
  _$GetAllStudentCopyWithImpl(this._self, this._then);

  final GetAllStudent _self;
  final $Res Function(GetAllStudent) _then;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = freezed,
    Object? search = freezed,
    Object? id = null,
  }) {
    return _then(GetAllStudent(
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      search: freezed == search
          ? _self.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class SaveAttendance implements LessonEvent {
  const SaveAttendance(
      {required this.classId,
      required final List<AttendanceStudentEntity> students})
      : _students = students;

  final int classId;
  final List<AttendanceStudentEntity> _students;
  List<AttendanceStudentEntity> get students {
    if (_students is EqualUnmodifiableListView) return _students;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_students);
  }

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SaveAttendanceCopyWith<SaveAttendance> get copyWith =>
      _$SaveAttendanceCopyWithImpl<SaveAttendance>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SaveAttendance &&
            (identical(other.classId, classId) || other.classId == classId) &&
            const DeepCollectionEquality().equals(other._students, _students));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, classId, const DeepCollectionEquality().hash(_students));

  @override
  String toString() {
    return 'LessonEvent.saveAttendance(classId: $classId, students: $students)';
  }
}

/// @nodoc
abstract mixin class $SaveAttendanceCopyWith<$Res>
    implements $LessonEventCopyWith<$Res> {
  factory $SaveAttendanceCopyWith(
          SaveAttendance value, $Res Function(SaveAttendance) _then) =
      _$SaveAttendanceCopyWithImpl;
  @useResult
  $Res call({int classId, List<AttendanceStudentEntity> students});
}

/// @nodoc
class _$SaveAttendanceCopyWithImpl<$Res>
    implements $SaveAttendanceCopyWith<$Res> {
  _$SaveAttendanceCopyWithImpl(this._self, this._then);

  final SaveAttendance _self;
  final $Res Function(SaveAttendance) _then;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? classId = null,
    Object? students = null,
  }) {
    return _then(SaveAttendance(
      classId: null == classId
          ? _self.classId
          : classId // ignore: cast_nullable_to_non_nullable
              as int,
      students: null == students
          ? _self._students
          : students // ignore: cast_nullable_to_non_nullable
              as List<AttendanceStudentEntity>,
    ));
  }
}

/// @nodoc

class UpdateLesson implements LessonEvent {
  const UpdateLesson(
      {required this.lessonId,
      this.exerciseFileName,
      this.videoFileName,
      this.note,
      final List<LessonEntity>? lessonIds})
      : _lessonIds = lessonIds;

  final int lessonId;
  final String? exerciseFileName;
  final String? videoFileName;
  final String? note;
  final List<LessonEntity>? _lessonIds;
  List<LessonEntity>? get lessonIds {
    final value = _lessonIds;
    if (value == null) return null;
    if (_lessonIds is EqualUnmodifiableListView) return _lessonIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateLessonCopyWith<UpdateLesson> get copyWith =>
      _$UpdateLessonCopyWithImpl<UpdateLesson>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateLesson &&
            (identical(other.lessonId, lessonId) ||
                other.lessonId == lessonId) &&
            (identical(other.exerciseFileName, exerciseFileName) ||
                other.exerciseFileName == exerciseFileName) &&
            (identical(other.videoFileName, videoFileName) ||
                other.videoFileName == videoFileName) &&
            (identical(other.note, note) || other.note == note) &&
            const DeepCollectionEquality()
                .equals(other._lessonIds, _lessonIds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lessonId, exerciseFileName,
      videoFileName, note, const DeepCollectionEquality().hash(_lessonIds));

  @override
  String toString() {
    return 'LessonEvent.updateLesson(lessonId: $lessonId, exerciseFileName: $exerciseFileName, videoFileName: $videoFileName, note: $note, lessonIds: $lessonIds)';
  }
}

/// @nodoc
abstract mixin class $UpdateLessonCopyWith<$Res>
    implements $LessonEventCopyWith<$Res> {
  factory $UpdateLessonCopyWith(
          UpdateLesson value, $Res Function(UpdateLesson) _then) =
      _$UpdateLessonCopyWithImpl;
  @useResult
  $Res call(
      {int lessonId,
      String? exerciseFileName,
      String? videoFileName,
      String? note,
      List<LessonEntity>? lessonIds});
}

/// @nodoc
class _$UpdateLessonCopyWithImpl<$Res> implements $UpdateLessonCopyWith<$Res> {
  _$UpdateLessonCopyWithImpl(this._self, this._then);

  final UpdateLesson _self;
  final $Res Function(UpdateLesson) _then;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lessonId = null,
    Object? exerciseFileName = freezed,
    Object? videoFileName = freezed,
    Object? note = freezed,
    Object? lessonIds = freezed,
  }) {
    return _then(UpdateLesson(
      lessonId: null == lessonId
          ? _self.lessonId
          : lessonId // ignore: cast_nullable_to_non_nullable
              as int,
      exerciseFileName: freezed == exerciseFileName
          ? _self.exerciseFileName
          : exerciseFileName // ignore: cast_nullable_to_non_nullable
              as String?,
      videoFileName: freezed == videoFileName
          ? _self.videoFileName
          : videoFileName // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      lessonIds: freezed == lessonIds
          ? _self._lessonIds
          : lessonIds // ignore: cast_nullable_to_non_nullable
              as List<LessonEntity>?,
    ));
  }
}

/// @nodoc

class GetDetailLesson implements LessonEvent {
  const GetDetailLesson({required this.id});

  final int id;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetDetailLessonCopyWith<GetDetailLesson> get copyWith =>
      _$GetDetailLessonCopyWithImpl<GetDetailLesson>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetDetailLesson &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'LessonEvent.getDetailLesson(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetDetailLessonCopyWith<$Res>
    implements $LessonEventCopyWith<$Res> {
  factory $GetDetailLessonCopyWith(
          GetDetailLesson value, $Res Function(GetDetailLesson) _then) =
      _$GetDetailLessonCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetDetailLessonCopyWithImpl<$Res>
    implements $GetDetailLessonCopyWith<$Res> {
  _$GetDetailLessonCopyWithImpl(this._self, this._then);

  final GetDetailLesson _self;
  final $Res Function(GetDetailLesson) _then;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetDetailLesson(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetWeeklyClassroomStats implements LessonEvent {
  const GetWeeklyClassroomStats();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetWeeklyClassroomStats);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LessonEvent.getWeeklyClassroomStats()';
  }
}

/// @nodoc

class UpdateClassStatus implements LessonEvent {
  const UpdateClassStatus({required this.lessonId, required this.status});

  final int lessonId;
  final String status;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateClassStatusCopyWith<UpdateClassStatus> get copyWith =>
      _$UpdateClassStatusCopyWithImpl<UpdateClassStatus>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateClassStatus &&
            (identical(other.lessonId, lessonId) ||
                other.lessonId == lessonId) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lessonId, status);

  @override
  String toString() {
    return 'LessonEvent.updateClassStatus(lessonId: $lessonId, status: $status)';
  }
}

/// @nodoc
abstract mixin class $UpdateClassStatusCopyWith<$Res>
    implements $LessonEventCopyWith<$Res> {
  factory $UpdateClassStatusCopyWith(
          UpdateClassStatus value, $Res Function(UpdateClassStatus) _then) =
      _$UpdateClassStatusCopyWithImpl;
  @useResult
  $Res call({int lessonId, String status});
}

/// @nodoc
class _$UpdateClassStatusCopyWithImpl<$Res>
    implements $UpdateClassStatusCopyWith<$Res> {
  _$UpdateClassStatusCopyWithImpl(this._self, this._then);

  final UpdateClassStatus _self;
  final $Res Function(UpdateClassStatus) _then;

  /// Create a copy of LessonEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lessonId = null,
    Object? status = null,
  }) {
    return _then(UpdateClassStatus(
      lessonId: null == lessonId
          ? _self.lessonId
          : lessonId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$LessonState {
  bool get isLoading;
  bool get updateClassSuccess;
  bool get updateClassStatusSuccess;
  bool get saveAttendanceSuccess;
  Failure? get failure;
  LessonSessionEntity? get lessonSessionEntity;
  DashboardPendingEntity? get dashboardPendingEntity;
  List<LessonSessionEntity> get todayClassList;
  List<LessonSessionEntity> get completedClassList;
  List<AttendanceStudentEntity> get student;

  /// Create a copy of LessonState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LessonStateCopyWith<LessonState> get copyWith =>
      _$LessonStateCopyWithImpl<LessonState>(this as LessonState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LessonState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.updateClassSuccess, updateClassSuccess) ||
                other.updateClassSuccess == updateClassSuccess) &&
            (identical(
                    other.updateClassStatusSuccess, updateClassStatusSuccess) ||
                other.updateClassStatusSuccess == updateClassStatusSuccess) &&
            (identical(other.saveAttendanceSuccess, saveAttendanceSuccess) ||
                other.saveAttendanceSuccess == saveAttendanceSuccess) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.lessonSessionEntity, lessonSessionEntity) ||
                other.lessonSessionEntity == lessonSessionEntity) &&
            (identical(other.dashboardPendingEntity, dashboardPendingEntity) ||
                other.dashboardPendingEntity == dashboardPendingEntity) &&
            const DeepCollectionEquality()
                .equals(other.todayClassList, todayClassList) &&
            const DeepCollectionEquality()
                .equals(other.completedClassList, completedClassList) &&
            const DeepCollectionEquality().equals(other.student, student));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      updateClassSuccess,
      updateClassStatusSuccess,
      saveAttendanceSuccess,
      failure,
      lessonSessionEntity,
      dashboardPendingEntity,
      const DeepCollectionEquality().hash(todayClassList),
      const DeepCollectionEquality().hash(completedClassList),
      const DeepCollectionEquality().hash(student));

  @override
  String toString() {
    return 'LessonState(isLoading: $isLoading, updateClassSuccess: $updateClassSuccess, updateClassStatusSuccess: $updateClassStatusSuccess, saveAttendanceSuccess: $saveAttendanceSuccess, failure: $failure, lessonSessionEntity: $lessonSessionEntity, dashboardPendingEntity: $dashboardPendingEntity, todayClassList: $todayClassList, completedClassList: $completedClassList, student: $student)';
  }
}

/// @nodoc
abstract mixin class $LessonStateCopyWith<$Res> {
  factory $LessonStateCopyWith(
          LessonState value, $Res Function(LessonState) _then) =
      _$LessonStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool updateClassSuccess,
      bool updateClassStatusSuccess,
      bool saveAttendanceSuccess,
      Failure? failure,
      LessonSessionEntity? lessonSessionEntity,
      DashboardPendingEntity? dashboardPendingEntity,
      List<LessonSessionEntity> todayClassList,
      List<LessonSessionEntity> completedClassList,
      List<AttendanceStudentEntity> student});
}

/// @nodoc
class _$LessonStateCopyWithImpl<$Res> implements $LessonStateCopyWith<$Res> {
  _$LessonStateCopyWithImpl(this._self, this._then);

  final LessonState _self;
  final $Res Function(LessonState) _then;

  /// Create a copy of LessonState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? updateClassSuccess = null,
    Object? updateClassStatusSuccess = null,
    Object? saveAttendanceSuccess = null,
    Object? failure = freezed,
    Object? lessonSessionEntity = freezed,
    Object? dashboardPendingEntity = freezed,
    Object? todayClassList = null,
    Object? completedClassList = null,
    Object? student = null,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      updateClassSuccess: null == updateClassSuccess
          ? _self.updateClassSuccess
          : updateClassSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      updateClassStatusSuccess: null == updateClassStatusSuccess
          ? _self.updateClassStatusSuccess
          : updateClassStatusSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      saveAttendanceSuccess: null == saveAttendanceSuccess
          ? _self.saveAttendanceSuccess
          : saveAttendanceSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      lessonSessionEntity: freezed == lessonSessionEntity
          ? _self.lessonSessionEntity
          : lessonSessionEntity // ignore: cast_nullable_to_non_nullable
              as LessonSessionEntity?,
      dashboardPendingEntity: freezed == dashboardPendingEntity
          ? _self.dashboardPendingEntity
          : dashboardPendingEntity // ignore: cast_nullable_to_non_nullable
              as DashboardPendingEntity?,
      todayClassList: null == todayClassList
          ? _self.todayClassList
          : todayClassList // ignore: cast_nullable_to_non_nullable
              as List<LessonSessionEntity>,
      completedClassList: null == completedClassList
          ? _self.completedClassList
          : completedClassList // ignore: cast_nullable_to_non_nullable
              as List<LessonSessionEntity>,
      student: null == student
          ? _self.student
          : student // ignore: cast_nullable_to_non_nullable
              as List<AttendanceStudentEntity>,
    ));
  }
}

/// Adds pattern-matching-related methods to [LessonState].
extension LessonStatePatterns on LessonState {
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
    TResult Function(_LessonState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LessonState() when $default != null:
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
    TResult Function(_LessonState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonState():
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
    TResult? Function(_LessonState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonState() when $default != null:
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
            bool updateClassSuccess,
            bool updateClassStatusSuccess,
            bool saveAttendanceSuccess,
            Failure? failure,
            LessonSessionEntity? lessonSessionEntity,
            DashboardPendingEntity? dashboardPendingEntity,
            List<LessonSessionEntity> todayClassList,
            List<LessonSessionEntity> completedClassList,
            List<AttendanceStudentEntity> student)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LessonState() when $default != null:
        return $default(
            _that.isLoading,
            _that.updateClassSuccess,
            _that.updateClassStatusSuccess,
            _that.saveAttendanceSuccess,
            _that.failure,
            _that.lessonSessionEntity,
            _that.dashboardPendingEntity,
            _that.todayClassList,
            _that.completedClassList,
            _that.student);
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
            bool updateClassSuccess,
            bool updateClassStatusSuccess,
            bool saveAttendanceSuccess,
            Failure? failure,
            LessonSessionEntity? lessonSessionEntity,
            DashboardPendingEntity? dashboardPendingEntity,
            List<LessonSessionEntity> todayClassList,
            List<LessonSessionEntity> completedClassList,
            List<AttendanceStudentEntity> student)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonState():
        return $default(
            _that.isLoading,
            _that.updateClassSuccess,
            _that.updateClassStatusSuccess,
            _that.saveAttendanceSuccess,
            _that.failure,
            _that.lessonSessionEntity,
            _that.dashboardPendingEntity,
            _that.todayClassList,
            _that.completedClassList,
            _that.student);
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
            bool updateClassSuccess,
            bool updateClassStatusSuccess,
            bool saveAttendanceSuccess,
            Failure? failure,
            LessonSessionEntity? lessonSessionEntity,
            DashboardPendingEntity? dashboardPendingEntity,
            List<LessonSessionEntity> todayClassList,
            List<LessonSessionEntity> completedClassList,
            List<AttendanceStudentEntity> student)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LessonState() when $default != null:
        return $default(
            _that.isLoading,
            _that.updateClassSuccess,
            _that.updateClassStatusSuccess,
            _that.saveAttendanceSuccess,
            _that.failure,
            _that.lessonSessionEntity,
            _that.dashboardPendingEntity,
            _that.todayClassList,
            _that.completedClassList,
            _that.student);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _LessonState implements LessonState {
  const _LessonState(
      {this.isLoading = false,
      this.updateClassSuccess = false,
      this.updateClassStatusSuccess = false,
      this.saveAttendanceSuccess = false,
      this.failure,
      this.lessonSessionEntity,
      this.dashboardPendingEntity,
      final List<LessonSessionEntity> todayClassList = const [],
      final List<LessonSessionEntity> completedClassList = const [],
      final List<AttendanceStudentEntity> student = const []})
      : _todayClassList = todayClassList,
        _completedClassList = completedClassList,
        _student = student;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool updateClassSuccess;
  @override
  @JsonKey()
  final bool updateClassStatusSuccess;
  @override
  @JsonKey()
  final bool saveAttendanceSuccess;
  @override
  final Failure? failure;
  @override
  final LessonSessionEntity? lessonSessionEntity;
  @override
  final DashboardPendingEntity? dashboardPendingEntity;
  final List<LessonSessionEntity> _todayClassList;
  @override
  @JsonKey()
  List<LessonSessionEntity> get todayClassList {
    if (_todayClassList is EqualUnmodifiableListView) return _todayClassList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_todayClassList);
  }

  final List<LessonSessionEntity> _completedClassList;
  @override
  @JsonKey()
  List<LessonSessionEntity> get completedClassList {
    if (_completedClassList is EqualUnmodifiableListView)
      return _completedClassList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_completedClassList);
  }

  final List<AttendanceStudentEntity> _student;
  @override
  @JsonKey()
  List<AttendanceStudentEntity> get student {
    if (_student is EqualUnmodifiableListView) return _student;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_student);
  }

  /// Create a copy of LessonState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LessonStateCopyWith<_LessonState> get copyWith =>
      __$LessonStateCopyWithImpl<_LessonState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LessonState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.updateClassSuccess, updateClassSuccess) ||
                other.updateClassSuccess == updateClassSuccess) &&
            (identical(
                    other.updateClassStatusSuccess, updateClassStatusSuccess) ||
                other.updateClassStatusSuccess == updateClassStatusSuccess) &&
            (identical(other.saveAttendanceSuccess, saveAttendanceSuccess) ||
                other.saveAttendanceSuccess == saveAttendanceSuccess) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.lessonSessionEntity, lessonSessionEntity) ||
                other.lessonSessionEntity == lessonSessionEntity) &&
            (identical(other.dashboardPendingEntity, dashboardPendingEntity) ||
                other.dashboardPendingEntity == dashboardPendingEntity) &&
            const DeepCollectionEquality()
                .equals(other._todayClassList, _todayClassList) &&
            const DeepCollectionEquality()
                .equals(other._completedClassList, _completedClassList) &&
            const DeepCollectionEquality().equals(other._student, _student));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      updateClassSuccess,
      updateClassStatusSuccess,
      saveAttendanceSuccess,
      failure,
      lessonSessionEntity,
      dashboardPendingEntity,
      const DeepCollectionEquality().hash(_todayClassList),
      const DeepCollectionEquality().hash(_completedClassList),
      const DeepCollectionEquality().hash(_student));

  @override
  String toString() {
    return 'LessonState(isLoading: $isLoading, updateClassSuccess: $updateClassSuccess, updateClassStatusSuccess: $updateClassStatusSuccess, saveAttendanceSuccess: $saveAttendanceSuccess, failure: $failure, lessonSessionEntity: $lessonSessionEntity, dashboardPendingEntity: $dashboardPendingEntity, todayClassList: $todayClassList, completedClassList: $completedClassList, student: $student)';
  }
}

/// @nodoc
abstract mixin class _$LessonStateCopyWith<$Res>
    implements $LessonStateCopyWith<$Res> {
  factory _$LessonStateCopyWith(
          _LessonState value, $Res Function(_LessonState) _then) =
      __$LessonStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool updateClassSuccess,
      bool updateClassStatusSuccess,
      bool saveAttendanceSuccess,
      Failure? failure,
      LessonSessionEntity? lessonSessionEntity,
      DashboardPendingEntity? dashboardPendingEntity,
      List<LessonSessionEntity> todayClassList,
      List<LessonSessionEntity> completedClassList,
      List<AttendanceStudentEntity> student});
}

/// @nodoc
class __$LessonStateCopyWithImpl<$Res> implements _$LessonStateCopyWith<$Res> {
  __$LessonStateCopyWithImpl(this._self, this._then);

  final _LessonState _self;
  final $Res Function(_LessonState) _then;

  /// Create a copy of LessonState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? updateClassSuccess = null,
    Object? updateClassStatusSuccess = null,
    Object? saveAttendanceSuccess = null,
    Object? failure = freezed,
    Object? lessonSessionEntity = freezed,
    Object? dashboardPendingEntity = freezed,
    Object? todayClassList = null,
    Object? completedClassList = null,
    Object? student = null,
  }) {
    return _then(_LessonState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      updateClassSuccess: null == updateClassSuccess
          ? _self.updateClassSuccess
          : updateClassSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      updateClassStatusSuccess: null == updateClassStatusSuccess
          ? _self.updateClassStatusSuccess
          : updateClassStatusSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      saveAttendanceSuccess: null == saveAttendanceSuccess
          ? _self.saveAttendanceSuccess
          : saveAttendanceSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure?,
      lessonSessionEntity: freezed == lessonSessionEntity
          ? _self.lessonSessionEntity
          : lessonSessionEntity // ignore: cast_nullable_to_non_nullable
              as LessonSessionEntity?,
      dashboardPendingEntity: freezed == dashboardPendingEntity
          ? _self.dashboardPendingEntity
          : dashboardPendingEntity // ignore: cast_nullable_to_non_nullable
              as DashboardPendingEntity?,
      todayClassList: null == todayClassList
          ? _self._todayClassList
          : todayClassList // ignore: cast_nullable_to_non_nullable
              as List<LessonSessionEntity>,
      completedClassList: null == completedClassList
          ? _self._completedClassList
          : completedClassList // ignore: cast_nullable_to_non_nullable
              as List<LessonSessionEntity>,
      student: null == student
          ? _self._student
          : student // ignore: cast_nullable_to_non_nullable
              as List<AttendanceStudentEntity>,
    ));
  }
}

// dart format on
