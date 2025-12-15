import 'package:flights_app/provider/flight_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/flight_status_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FlightProvider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: FlightStatusScreen(),
      ),
    );
  }
}
