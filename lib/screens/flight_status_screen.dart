import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flights_app/provider/flight_provider.dart';
import '../widgets/flight_card.dart';

class FlightStatusScreen extends StatelessWidget {
  const FlightStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Flight Status'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Arrivals'),
              Tab(text: 'Departures'),
            ],
          ),
        ),
        body: Consumer<FlightProvider>(
          builder: (context, provider, _) {
            return TabBarView(
              children: [
                ListView.builder(
                  itemCount: provider.arrivals.length,
                  itemBuilder: (context, index) {
                    return FlightCard(
                      flight: provider.arrivals[index],
                    );
                  },
                ),
                ListView.builder(
                  itemCount: provider.departures.length,
                  itemBuilder: (context, index) {
                    return FlightCard(
                      flight: provider.departures[index],
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
