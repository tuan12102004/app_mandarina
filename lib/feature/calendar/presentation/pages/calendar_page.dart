import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/calendar/presentation/blocs/calendar_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../home/presentation/widgets/enums/class_status.dart';
import '../widget/calendar_grid.dart';
import '../widget/calendar_header.dart';
import '../widget/lessons_list.dart';
import '../widget/weekdays_row.dart';


class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> with AutomaticKeepAliveClientMixin {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  late final CalendarBloc _calendarBloc;

  @override
  void initState() {
    super.initState();
    _calendarBloc = sl<CalendarBloc>();
    _selectedDay = DateTime.now();
    _loadMonth(_focusedDay);
    _fetchLessons(_selectedDay!);
  }

  void _loadMonth(DateTime month) {
    final fromDate = "${month.year}-${month.month.toString().padLeft(2, '0')}-01";
    final toDate =
        "${month.year}-${month.month.toString().padLeft(2, '0')}-${DateUtils.getDaysInMonth(month.year, month.month)}";

    _calendarBloc.add(CalendarEvent.getAllDatesOnMonth(
      fromDate: fromDate,
      toDate: toDate,
    ));
  }

  void _fetchLessons(DateTime day) {
    final dateString =
        "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}";
    _calendarBloc.add(GetScheduleByDate(date: dateString));
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final displayDay = _selectedDay ?? DateTime.now();

    return UnfocusWidget(
      child: BlocProvider.value(
        value: _calendarBloc,
        child: Scaffold(
          appBar: CustomAppbar(
            title: const Text("Lịch theo tháng"),
            automaticallyImplyLeading: false,
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
            child: RefreshIndicator(
              onRefresh: () async {
                _fetchLessons(_selectedDay!);
                await Future.delayed(const Duration(milliseconds: 500));
              },
              child: ListView(
                children: [
                  Column(
                    spacing: 12.h,
                    children: [
                      Column(
                        spacing: 17.h,
                        children: [
                          Row(
                            spacing: 8.w,
                            children: [
                              Container(
                                width: 6.w,
                                height: 6.h,
                                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                              ),
                              Text('Có lớp học', style: Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                          // Calendar header
                          CalendarHeader(
                            focusedDay: _focusedDay,
                            onPrevMonth: () {
                              final newMonth = DateTime(_focusedDay.year, _focusedDay.month - 1);
                              setState(() => _focusedDay = newMonth);
                              _loadMonth(newMonth);
                            },
                            onNextMonth: () {
                              final newMonth = DateTime(_focusedDay.year, _focusedDay.month + 1);
                              setState(() => _focusedDay = newMonth);
                              _loadMonth(newMonth);
                            },
                          )
                        ],
                      ),
                      // Weekdays
                      WeekdaysRow(),
                      // Calendar grid
                      BlocBuilder<CalendarBloc, CalendarState>(
                        builder: (context, state) {
                          return CalendarGrid(
                            focusedDay: _focusedDay,
                            selectedDay: _selectedDay,
                            availableDates: state.availableDates,
                            onSelectDay: (day) {
                              setState(() => _selectedDay = day);
                              _fetchLessons(day);
                            },
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  // Selected date display
                  Container(
                    width: double.infinity,
                    height: 46.h,
                    padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                    margin: EdgeInsets.only(bottom: 32.h),
                    decoration: BoxDecoration(
                        color: Backgrounds.backgroundsBrand, borderRadius: BorderRadius.circular(12.r)),
                    child: Text(
                      "${displayDay.day.toString().padLeft(2, '0')}/${displayDay.month.toString().padLeft(2, '0')}/${displayDay.year}",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  // Lessons list
                  BlocBuilder<CalendarBloc, CalendarState>(
                    builder: (context, state) {
                      if (state.isLoading) return const Center(child: CircularProgressIndicator());
                      return LessonsList(
                        lessons: state.lessonsOfSelectedDay,
                        onLessonTap: (lesson) {
                          final status = lesson.status != null
                              ? ClassStatusExt.fromApi(lesson.status!)
                              : ClassStatus.notStarted;
                          switch (status) {
                            case ClassStatus.notStarted:
                              context.push('/home/detail-class', extra: {'id': lesson.id});
                              break;
                            case ClassStatus.completed:
                              context.push('/home/detail-class-completed', extra: {'id': lesson.id});
                              break;
                            case ClassStatus.cancelled:
                              showAppSnackbar(context,
                                  snackbarType: SnackbarType.error, content: 'Lớp học này đã hủy');
                              break;
                          }
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
