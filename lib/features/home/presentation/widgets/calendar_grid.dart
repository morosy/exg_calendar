import 'package:exg_calendar/features/home/application/calendar_month.dart';
import 'package:exg_calendar/features/home/presentation/widgets/calendar_day_cell.dart';
import 'package:flutter/material.dart';

class CalendarGrid extends StatelessWidget {
  const CalendarGrid({
    super.key,
    required this.visibleMonth,
    required this.onDateSelected,
  });

  static const List<String> _weekdayLabels = <String>[
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
  ];

  final DateTime visibleMonth;
  final ValueChanged<DateTime> onDateSelected;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<CalendarDayEntry> calendarDays = CalendarMonthBuilder.build(
      visibleMonth,
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: _weekdayLabels.map((String label) {
                return Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        label,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            Expanded(
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                ),
                itemCount: calendarDays.length,
                itemBuilder: (BuildContext context, int index) {
                  final CalendarDayEntry entry = calendarDays[index];

                  return CalendarDayCell(
                    date: entry.date,
                    isInCurrentMonth: entry.isInCurrentMonth,
                    isToday: DateUtils.isSameDay(entry.date, DateTime.now()),
                    onTap: () {
                      onDateSelected(entry.date);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
