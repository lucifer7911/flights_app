import 'dart:async';
import 'package:flutter/material.dart';
import '../models/flight_model.dart';
import '../services/flight_service.dart';

class FlightProvider extends ChangeNotifier {
  final FlightService _service = FlightService();
  List<Flight> flights = [];

  FlightProvider() {
    print('FlightProvider initialized');
    fetchFlights();
  }

  Future<void> fetchFlights() async {
    print('fetchFlights called');

    try {
      flights = await _service.fetchFlights();
      print('Flights fetched: ${flights.length}');
      notifyListeners();
    } catch (e) {
      print('Error: $e');
    }
  }

  List<Flight> get arrivals =>
      flights.where((f) => f.nature == 'DA' || f.nature == 'IA').toList();

  List<Flight> get departures =>
      flights.where((f) => f.nature == 'DD' || f.nature == 'ID').toList();
}
