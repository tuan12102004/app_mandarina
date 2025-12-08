import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/constants/app_colors.dart';
import 'package:app_madarin_3081_staff/feature/calendar/presentation/blocs/calendar_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/service_locator.dart';
import '../../../home/presentation/widgets/home_page/today_class/horizontal_card_item.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> with AutomaticKeepAliveClientMixin{
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  late final CalendarBloc _calendarBloc;
  final Map<String, List<String>> _monthCache = {};

  @override
  void initState() {
    super.initState();
    _calendarBloc = sl<CalendarBloc>();
    _selectedDay = DateTime.now();

    _loadMonth(_focusedDay); // load
    final todayString =
        "${_selectedDay!.year}-${_selectedDay!.month.toString().padLeft(2,'0')}-${_selectedDay!.day.toString().padLeft(2,'0')}";
    _calendarBloc.add(GetScheduleByDate(date: todayString));
  }


  void _loadMonth(DateTime month) {
    final fromDate = "${month.year}-${month.month.toString().padLeft(2,'0')}-01";
    final toDate =
        "${month.year}-${month.month.toString().padLeft(2,'0')}-${DateUtils.getDaysInMonth(month.year, month.month)}";

    _calendarBloc.add(CalendarEvent.getAllDatesOnMonth(
      fromDate: fromDate,
      toDate: toDate,
    ));
  }



  final List<String> weekdays = ["T2", "T3", "T4", "T5", "T6", "T7", "CN"];

  int _daysInMonth(DateTime date) => DateUtils.getDaysInMonth(date.year, date.month);

  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    final daysInMonth = _daysInMonth(_focusedDay);
    final firstWeekday = DateTime(_focusedDay.year, _focusedDay.month, 1).weekday;
    final totalCells = daysInMonth + firstWeekday - 1;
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 8.w,
                  children: [
                    Container(
                      width: 6.w,
                      height: 6.h,
                      decoration:
                      const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                    ),
                    Text(
                      'Có lớp học',
                      style: Theme.of(context).textTheme.bodyMedium,
                    )
                  ],
                ),
                SizedBox(height: 17.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Prev month
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios),
                      onPressed: () {
                        final newMonth = DateTime(_focusedDay.year, _focusedDay.month - 1);
                        setState(() => _focusedDay = newMonth);
                        _loadMonth(newMonth);
                      },
                    ),
                    Text(
                      "Tháng ${_focusedDay.month}/${_focusedDay.year}",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    // Next month
                    IconButton(
                      icon: const Icon(Icons.arrow_forward_ios),
                      onPressed: () {
                        final newMonth = DateTime(_focusedDay.year, _focusedDay.month + 1);
                        setState(() => _focusedDay = newMonth);
                        _loadMonth(newMonth);
                      },
                    ),
                  ],
                ),
                // Weekdays row
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            color: Miscellaneous.miscellaneousGeneralsBorder,
                            width: 0.5.w)),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Row(
                    children: weekdays
                        .map((day) => Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                              fontWeight: FontWeight.w600,
                              color: Texts.textsTertiary),
                        ),
                      ),
                    ))
                        .toList(),
                  ),
                ),
                SizedBox(height: 12.h),
                // Grid ngày
                BlocBuilder<CalendarBloc, CalendarState>(
                  builder: (context, state) {
                    return SizedBox(
                      height: 300.h,
                      child: GridView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: totalCells,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 4,
                          crossAxisSpacing: 4,
                        ),
                        itemBuilder: (context, index) {
                          if (index < firstWeekday - 1) return const SizedBox.shrink();

                          final dayNumber = index - (firstWeekday - 1) + 1;
                          final day = DateTime(_focusedDay.year, _focusedDay.month, dayNumber);

                          final dayString =
                              "${day.year}-${day.month.toString().padLeft(2,'0')}-${day.day.toString().padLeft(2,'0')}";

                          final hasMarker = state.availableDates.contains(dayString);

                          final isSelected = _selectedDay?.day == day.day;
                          final today = DateTime.now();
                          final isToday = day.year == today.year &&
                              day.month == today.month &&
                              day.day == today.day;

                          return GestureDetector(
                            onTap: () {
                              setState(() => _selectedDay = day);
                              final dateString =
                                  "${day.year}-${day.month.toString().padLeft(2,'0')}-${day.day.toString().padLeft(2,'0')}";
                              _calendarBloc.add(GetScheduleByDate(date: dateString));
                            },
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 40.w,
                                  height: 40.w,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Brands.brandsPrimaryCoralRed
                                        : isToday
                                        ? ColorRamp.coralRed100
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    '$dayNumber',
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : Colors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                if (hasMarker && !isSelected)
                                  Positioned(
                                    bottom: 4,
                                    child: Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                          color: Colors.red, shape: BoxShape.circle),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                // Selected date display
                Container(
                  width: double.infinity,
                  height: 46.h,
                  padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                  decoration: BoxDecoration(
                      color: Backgrounds.backgroundsBrand,
                      borderRadius: BorderRadius.circular(12.r)),
                  child: Text(
                    "${displayDay.day.toString().padLeft(2, '0')}/${displayDay.month.toString().padLeft(2, '0')}/${displayDay.year}",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                // Lessons list
                Expanded(
                  child: BlocBuilder<CalendarBloc, CalendarState>(
                    builder: (context, state) {
                      final lessons = state.lessonsOfSelectedDay;
                      if (lessons.isEmpty) {
                        return const Center(child: Text("Không có lớp học"));
                      }
                      return ListView.builder(
                        itemCount: lessons.length,
                        itemBuilder: (context, index) {
                          final lesson = lessons[index];
                          return HorizontalCardItem(
                            todayClassItem: lesson,
                            onPressed: () {},
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
