part of 'calendar_bloc.dart';

@freezed
sealed class CalendarState with _$CalendarState {
  const factory CalendarState({
    @Default(false) bool isLoading,
    @Default([]) List<String> availableDates,
    @Default([]) List<LessonSessionEntity> lessonsOfSelectedDay,
    String? failure,
    String? selectedDate,
  }) = _CalendarState;
}