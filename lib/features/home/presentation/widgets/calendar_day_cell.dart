import 'package:flutter/material.dart';

class CalendarDayCell extends StatelessWidget {
  const CalendarDayCell({
    super.key,
    required this.date,
    required this.isInCurrentMonth,
    required this.isToday,
    required this.onTap,
  });

  final DateTime date;
  final bool isInCurrentMonth;
  final bool isToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final Color backgroundColor = isToday
        ? colorScheme.primaryContainer
        : colorScheme.surface;
    final Color textColor;

    if (isToday) {
      textColor = colorScheme.onPrimaryContainer;
    } else if (isInCurrentMonth) {
      textColor = colorScheme.onSurface;
    } else {
      textColor = colorScheme.onSurfaceVariant;
    }

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isToday ? colorScheme.primary : colorScheme.outlineVariant,
            ),
          ),
          padding: const EdgeInsets.all(8),
          child: Align(
            alignment: Alignment.topLeft,
            child: Text(
              '${date.day}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: textColor,
                fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
