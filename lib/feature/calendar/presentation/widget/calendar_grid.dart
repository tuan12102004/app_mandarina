import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';

class CalendarGrid extends StatelessWidget {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final List<String> availableDates;
  final Function(DateTime day) onSelectDay;

  const CalendarGrid({
    super.key,
    required this.focusedDay,
    this.selectedDay,
    required this.availableDates,
    required this.onSelectDay,
  });

  int _daysInMonth(DateTime date) => DateUtils.getDaysInMonth(date.year, date.month);

  @override
  Widget build(BuildContext context) {
    final daysInMonth = _daysInMonth(focusedDay);
    final firstWeekday = DateTime(focusedDay.year, focusedDay.month, 1).weekday;
    final totalCells = daysInMonth + firstWeekday - 1;
    final today = DateTime.now();

    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: totalCells,
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
      ),
      itemBuilder: (context, index) {
        if (index < firstWeekday - 1) return const SizedBox.shrink();
        final dayNumber = index - (firstWeekday - 1) + 1;
        final day = DateTime(focusedDay.year, focusedDay.month, dayNumber);
        final dayString =
            "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}";
        final hasMarker = availableDates.contains(dayString);
        final isSelected = selectedDay?.day == day.day;
        final isToday = day.year == today.year && day.month == today.month && day.day == today.day;

        return GestureDetector(
          onTap: () => onSelectDay(day),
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
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
