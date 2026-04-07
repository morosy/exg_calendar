import 'package:exg_calendar/features/create_event/presentation/create_event_screen.dart';
import 'package:exg_calendar/features/home/application/visible_month_provider.dart';
import 'package:exg_calendar/features/home/presentation/widgets/calendar_grid.dart';
import 'package:exg_calendar/features/home/presentation/widgets/calendar_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _openCreateEventScreen(BuildContext context, DateTime initialDate) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return CreateEventScreen(initialDate: initialDate);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final DateTime visibleMonth = ref.watch(visibleMonthProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CalendarHeader(
                visibleMonth: visibleMonth,
                onPreviousMonth: () {
                  ref.read(visibleMonthProvider.notifier).showPreviousMonth();
                },
                onNextMonth: () {
                  ref.read(visibleMonthProvider.notifier).showNextMonth();
                },
              ),
              const SizedBox(height: 16),
              Expanded(
                child: CalendarGrid(
                  visibleMonth: visibleMonth,
                  onDateSelected: (DateTime selectedDate) {
                    _openCreateEventScreen(context, selectedDate);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _openCreateEventScreen(context, DateTime.now());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
