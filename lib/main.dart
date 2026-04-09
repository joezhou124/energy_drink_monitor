import 'package:flutter/material.dart';
import 'screens/tracker_home_page.dart';

void main() {
  runApp(const EnergyTrackerApp());
}

class EnergyTrackerApp extends StatelessWidget {
  const EnergyTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Energy Drink Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const TrackerHomePage(),
    );
  }
}