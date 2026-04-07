import 'package:flutter_riverpod/flutter_riverpod.dart';

final visibleMonthProvider = NotifierProvider<VisibleMonthNotifier, DateTime>(
  VisibleMonthNotifier.new,
);

class VisibleMonthNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    final DateTime now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  void showPreviousMonth() {
    state = DateTime(state.year, state.month - 1);
  }

  void showNextMonth() {
    state = DateTime(state.year, state.month + 1);
  }
}
