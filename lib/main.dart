import 'package:exg_calendar/core/theme/app_theme.dart';
import 'package:exg_calendar/features/home/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: ExGCalendarApp()));
}

class ExGCalendarApp extends StatelessWidget {
  const ExGCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ExG-Calendar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const HomeScreen(),
    );
  }
}
