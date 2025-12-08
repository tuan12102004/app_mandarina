// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CalendarEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CalendarEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CalendarEvent()';
  }
}

/// @nodoc
class $CalendarEventCopyWith<$Res> {
  $CalendarEventCopyWith(CalendarEvent _, $Res Function(CalendarEvent) __);
}

/// Adds pattern-matching-related methods to [CalendarEvent].
extension CalendarEventPatterns on CalendarEvent {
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
    TResult Function(GetAllDatesOnMonth value)? getAllDatesOnMonth,
    TResult Function(GetScheduleByDate value)? getScheduleByDate,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetAllDatesOnMonth() when getAllDatesOnMonth != null:
        return getAllDatesOnMonth(_that);
      case GetScheduleByDate() when getScheduleByDate != null:
        return getScheduleByDate(_that);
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
    required TResult Function(GetAllDatesOnMonth value) getAllDatesOnMonth,
    required TResult Function(GetScheduleByDate value) getScheduleByDate,
  }) {
    final _that = this;
    switch (_that) {
      case GetAllDatesOnMonth():
        return getAllDatesOnMonth(_that);
      case GetScheduleByDate():
        return getScheduleByDate(_that);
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
    TResult? Function(GetAllDatesOnMonth value)? getAllDatesOnMonth,
    TResult? Function(GetScheduleByDate value)? getScheduleByDate,
  }) {
    final _that = this;
    switch (_that) {
      case GetAllDatesOnMonth() when getAllDatesOnMonth != null:
        return getAllDatesOnMonth(_that);
      case GetScheduleByDate() when getScheduleByDate != null:
        return getScheduleByDate(_that);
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
    TResult Function(String fromDate, String toDate)? getAllDatesOnMonth,
    TResult Function(String date)? getScheduleByDate,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetAllDatesOnMonth() when getAllDatesOnMonth != null:
        return getAllDatesOnMonth(_that.fromDate, _that.toDate);
      case GetScheduleByDate() when getScheduleByDate != null:
        return getScheduleByDate(_that.date);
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
    required TResult Function(String fromDate, String toDate)
        getAllDatesOnMonth,
    required TResult Function(String date) getScheduleByDate,
  }) {
    final _that = this;
    switch (_that) {
      case GetAllDatesOnMonth():
        return getAllDatesOnMonth(_that.fromDate, _that.toDate);
      case GetScheduleByDate():
        return getScheduleByDate(_that.date);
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
    TResult? Function(String fromDate, String toDate)? getAllDatesOnMonth,
    TResult? Function(String date)? getScheduleByDate,
  }) {
    final _that = this;
    switch (_that) {
      case GetAllDatesOnMonth() when getAllDatesOnMonth != null:
        return getAllDatesOnMonth(_that.fromDate, _that.toDate);
      case GetScheduleByDate() when getScheduleByDate != null:
        return getScheduleByDate(_that.date);
      case _:
        return null;
    }
  }
}

/// @nodoc

class GetAllDatesOnMonth implements CalendarEvent {
  const GetAllDatesOnMonth({required this.fromDate, required this.toDate});

  final String fromDate;
  final String toDate;

  /// Create a copy of CalendarEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetAllDatesOnMonthCopyWith<GetAllDatesOnMonth> get copyWith =>
      _$GetAllDatesOnMonthCopyWithImpl<GetAllDatesOnMonth>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetAllDatesOnMonth &&
            (identical(other.fromDate, fromDate) ||
                other.fromDate == fromDate) &&
            (identical(other.toDate, toDate) || other.toDate == toDate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fromDate, toDate);

  @override
  String toString() {
    return 'CalendarEvent.getAllDatesOnMonth(fromDate: $fromDate, toDate: $toDate)';
  }
}

/// @nodoc
abstract mixin class $GetAllDatesOnMonthCopyWith<$Res>
    implements $CalendarEventCopyWith<$Res> {
  factory $GetAllDatesOnMonthCopyWith(
          GetAllDatesOnMonth value, $Res Function(GetAllDatesOnMonth) _then) =
      _$GetAllDatesOnMonthCopyWithImpl;
  @useResult
  $Res call({String fromDate, String toDate});
}

/// @nodoc
class _$GetAllDatesOnMonthCopyWithImpl<$Res>
    implements $GetAllDatesOnMonthCopyWith<$Res> {
  _$GetAllDatesOnMonthCopyWithImpl(this._self, this._then);

  final GetAllDatesOnMonth _self;
  final $Res Function(GetAllDatesOnMonth) _then;

  /// Create a copy of CalendarEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fromDate = null,
    Object? toDate = null,
  }) {
    return _then(GetAllDatesOnMonth(
      fromDate: null == fromDate
          ? _self.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String,
      toDate: null == toDate
          ? _self.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class GetScheduleByDate implements CalendarEvent {
  const GetScheduleByDate({required this.date});

  final String date;

  /// Create a copy of CalendarEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetScheduleByDateCopyWith<GetScheduleByDate> get copyWith =>
      _$GetScheduleByDateCopyWithImpl<GetScheduleByDate>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetScheduleByDate &&
            (identical(other.date, date) || other.date == date));
  }

  @override
  int get hashCode => Object.hash(runtimeType, date);

  @override
  String toString() {
    return 'CalendarEvent.getScheduleByDate(date: $date)';
  }
}

/// @nodoc
abstract mixin class $GetScheduleByDateCopyWith<$Res>
    implements $CalendarEventCopyWith<$Res> {
  factory $GetScheduleByDateCopyWith(
          GetScheduleByDate value, $Res Function(GetScheduleByDate) _then) =
      _$GetScheduleByDateCopyWithImpl;
  @useResult
  $Res call({String date});
}

/// @nodoc
class _$GetScheduleByDateCopyWithImpl<$Res>
    implements $GetScheduleByDateCopyWith<$Res> {
  _$GetScheduleByDateCopyWithImpl(this._self, this._then);

  final GetScheduleByDate _self;
  final $Res Function(GetScheduleByDate) _then;

  /// Create a copy of CalendarEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
  }) {
    return _then(GetScheduleByDate(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$CalendarState {
  bool get isLoading;
  List<String> get availableDates;
  List<LessonSessionEntity> get lessonsOfSelectedDay;
  String? get failure;
  String? get selectedDate;

  /// Create a copy of CalendarState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CalendarStateCopyWith<CalendarState> get copyWith =>
      _$CalendarStateCopyWithImpl<CalendarState>(
          this as CalendarState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CalendarState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality()
                .equals(other.availableDates, availableDates) &&
            const DeepCollectionEquality()
                .equals(other.lessonsOfSelectedDay, lessonsOfSelectedDay) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      const DeepCollectionEquality().hash(availableDates),
      const DeepCollectionEquality().hash(lessonsOfSelectedDay),
      failure,
      selectedDate);

  @override
  String toString() {
    return 'CalendarState(isLoading: $isLoading, availableDates: $availableDates, lessonsOfSelectedDay: $lessonsOfSelectedDay, failure: $failure, selectedDate: $selectedDate)';
  }
}

/// @nodoc
abstract mixin class $CalendarStateCopyWith<$Res> {
  factory $CalendarStateCopyWith(
          CalendarState value, $Res Function(CalendarState) _then) =
      _$CalendarStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      List<String> availableDates,
      List<LessonSessionEntity> lessonsOfSelectedDay,
      String? failure,
      String? selectedDate});
}

/// @nodoc
class _$CalendarStateCopyWithImpl<$Res>
    implements $CalendarStateCopyWith<$Res> {
  _$CalendarStateCopyWithImpl(this._self, this._then);

  final CalendarState _self;
  final $Res Function(CalendarState) _then;

  /// Create a copy of CalendarState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? availableDates = null,
    Object? lessonsOfSelectedDay = null,
    Object? failure = freezed,
    Object? selectedDate = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      availableDates: null == availableDates
          ? _self.availableDates
          : availableDates // ignore: cast_nullable_to_non_nullable
              as List<String>,
      lessonsOfSelectedDay: null == lessonsOfSelectedDay
          ? _self.lessonsOfSelectedDay
          : lessonsOfSelectedDay // ignore: cast_nullable_to_non_nullable
              as List<LessonSessionEntity>,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedDate: freezed == selectedDate
          ? _self.selectedDate
          : selectedDate // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CalendarState].
extension CalendarStatePatterns on CalendarState {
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
    TResult Function(_CalendarState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalendarState() when $default != null:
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
    TResult Function(_CalendarState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarState():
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
    TResult? Function(_CalendarState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarState() when $default != null:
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
            List<String> availableDates,
            List<LessonSessionEntity> lessonsOfSelectedDay,
            String? failure,
            String? selectedDate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalendarState() when $default != null:
        return $default(_that.isLoading, _that.availableDates,
            _that.lessonsOfSelectedDay, _that.failure, _that.selectedDate);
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
            List<String> availableDates,
            List<LessonSessionEntity> lessonsOfSelectedDay,
            String? failure,
            String? selectedDate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarState():
        return $default(_that.isLoading, _that.availableDates,
            _that.lessonsOfSelectedDay, _that.failure, _that.selectedDate);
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
            List<String> availableDates,
            List<LessonSessionEntity> lessonsOfSelectedDay,
            String? failure,
            String? selectedDate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarState() when $default != null:
        return $default(_that.isLoading, _that.availableDates,
            _that.lessonsOfSelectedDay, _that.failure, _that.selectedDate);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CalendarState implements CalendarState {
  const _CalendarState(
      {this.isLoading = false,
      final List<String> availableDates = const [],
      final List<LessonSessionEntity> lessonsOfSelectedDay = const [],
      this.failure,
      this.selectedDate})
      : _availableDates = availableDates,
        _lessonsOfSelectedDay = lessonsOfSelectedDay;

  @override
  @JsonKey()
  final bool isLoading;
  final List<String> _availableDates;
  @override
  @JsonKey()
  List<String> get availableDates {
    if (_availableDates is EqualUnmodifiableListView) return _availableDates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableDates);
  }

  final List<LessonSessionEntity> _lessonsOfSelectedDay;
  @override
  @JsonKey()
  List<LessonSessionEntity> get lessonsOfSelectedDay {
    if (_lessonsOfSelectedDay is EqualUnmodifiableListView)
      return _lessonsOfSelectedDay;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lessonsOfSelectedDay);
  }

  @override
  final String? failure;
  @override
  final String? selectedDate;

  /// Create a copy of CalendarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CalendarStateCopyWith<_CalendarState> get copyWith =>
      __$CalendarStateCopyWithImpl<_CalendarState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CalendarState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality()
                .equals(other._availableDates, _availableDates) &&
            const DeepCollectionEquality()
                .equals(other._lessonsOfSelectedDay, _lessonsOfSelectedDay) &&
            (identical(other.failure, failure) || other.failure == failure) &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      const DeepCollectionEquality().hash(_availableDates),
      const DeepCollectionEquality().hash(_lessonsOfSelectedDay),
      failure,
      selectedDate);

  @override
  String toString() {
    return 'CalendarState(isLoading: $isLoading, availableDates: $availableDates, lessonsOfSelectedDay: $lessonsOfSelectedDay, failure: $failure, selectedDate: $selectedDate)';
  }
}

/// @nodoc
abstract mixin class _$CalendarStateCopyWith<$Res>
    implements $CalendarStateCopyWith<$Res> {
  factory _$CalendarStateCopyWith(
          _CalendarState value, $Res Function(_CalendarState) _then) =
      __$CalendarStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      List<String> availableDates,
      List<LessonSessionEntity> lessonsOfSelectedDay,
      String? failure,
      String? selectedDate});
}

/// @nodoc
class __$CalendarStateCopyWithImpl<$Res>
    implements _$CalendarStateCopyWith<$Res> {
  __$CalendarStateCopyWithImpl(this._self, this._then);

  final _CalendarState _self;
  final $Res Function(_CalendarState) _then;

  /// Create a copy of CalendarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? availableDates = null,
    Object? lessonsOfSelectedDay = null,
    Object? failure = freezed,
    Object? selectedDate = freezed,
  }) {
    return _then(_CalendarState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      availableDates: null == availableDates
          ? _self._availableDates
          : availableDates // ignore: cast_nullable_to_non_nullable
              as List<String>,
      lessonsOfSelectedDay: null == lessonsOfSelectedDay
          ? _self._lessonsOfSelectedDay
          : lessonsOfSelectedDay // ignore: cast_nullable_to_non_nullable
              as List<LessonSessionEntity>,
      failure: freezed == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedDate: freezed == selectedDate
          ? _self.selectedDate
          : selectedDate // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
