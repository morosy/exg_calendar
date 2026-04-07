import 'package:flutter/material.dart';

@immutable
class CalendarDayEntry {
  const CalendarDayEntry({required this.date, required this.isInCurrentMonth});

  final DateTime date;
  final bool isInCurrentMonth;
}

class CalendarMonthBuilder {
  static const int dayCellCount = 42;

  static List<CalendarDayEntry> build(DateTime visibleMonth) {
    final DateTime monthStart = DateTime(visibleMonth.year, visibleMonth.month);
    final int leadingDays = monthStart.weekday % DateTime.daysPerWeek;
    final DateTime firstVisibleDay = monthStart.subtract(
      Duration(days: leadingDays),
    );

    return List<CalendarDayEntry>.generate(dayCellCount, (int index) {
      final DateTime date = firstVisibleDay.add(Duration(days: index));
      final bool isInCurrentMonth =
          date.year == visibleMonth.year && date.month == visibleMonth.month;

      return CalendarDayEntry(date: date, isInCurrentMonth: isInCurrentMonth);
    });
  }
}
