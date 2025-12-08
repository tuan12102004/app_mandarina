import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../lesson/domain/entities/lesson_session_entity.dart';
import '../../domain/usecase/get_all_schedule_on_month_usecase.dart';
import '../../domain/usecase/get_schedule_by_date_usecase.dart';

part 'calendar_event.dart';

part 'calendar_state.dart';

part 'calendar_bloc.freezed.dart';

class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {
  final GetAllScheduleOnMonthUsecase getAllScheduleOnMonthUsecase;
  final GetScheduleByDateUsecase getScheduleByDateUsecase;
  final Map<String, List<String>> _monthCache = {};

  CalendarBloc({
    required this.getAllScheduleOnMonthUsecase,
    required this.getScheduleByDateUsecase,
  }) : super(const CalendarState()) {
    on<GetAllDatesOnMonth>(_onGetAllDatesOnMonth);
    on<GetScheduleByDate>(_onGetScheduleByDate);
  }

  Future<void> _onGetAllDatesOnMonth(
      GetAllDatesOnMonth event, Emitter<CalendarState> emit) async {
    final monthKey = event.fromDate.substring(0, 7); // "YYYY-MM"

    // Nếu đã có cache thì dùng luôn
    if (_monthCache.containsKey(monthKey)) {
      emit(state.copyWith(availableDates: _monthCache[monthKey]!));
      return;
    }

    emit(state.copyWith(isLoading: true, failure: null));

    try {
      final result = await getAllScheduleOnMonthUsecase(
        GetAllScheduleOnMonthParams(
          fromDate: event.fromDate,
          toDate: event.toDate,
        ),
      );

      result.fold(
            (failure) => emit(state.copyWith(isLoading: false, failure: failure.err)),
            (lessons) {
          final availableDates = lessons
              .map((e) => e.date != null
              ? "${e.date!.year}-${e.date!.month.toString().padLeft(2,'0')}-${e.date!.day.toString().padLeft(2,'0')}"
              : null)
              .whereType<String>()
              .toSet()
              .toList();

          _monthCache[monthKey] = availableDates;

          emit(state.copyWith(
            isLoading: false,
            availableDates: availableDates,
          ));
        },
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, failure: e.toString()));
    }
  }



  Future<void> _onGetScheduleByDate(
      GetScheduleByDate event, Emitter<CalendarState> emit) async {
    emit(state.copyWith(
        isLoading: true, failure: null, selectedDate: event.date));
    try {
      final result = await getScheduleByDateUsecase(
        GetScheduleByDateParams(date: event.date, status: 'pending'),
      );
      result.fold(
        (failure) =>
            emit(state.copyWith(isLoading: false, failure: failure.err)),
        (lessons) {
          emit(state.copyWith(
            isLoading: false,
            lessonsOfSelectedDay: lessons,
          ));
        },
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, failure: e.toString()));
    }
  }
}
