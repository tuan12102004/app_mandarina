part of 'calendar_bloc.dart';

@freezed
class CalendarEvent with _$CalendarEvent {
  const factory CalendarEvent.getAllDatesOnMonth({
    required String fromDate,
    required String toDate,
  }) = GetAllDatesOnMonth;

  const factory CalendarEvent.getScheduleByDate({
    required String date,
  }) = GetScheduleByDate;
}
