import 'package:flutter/material.dart';
import '../models/flight_model.dart';

class FlightCard extends StatelessWidget {
  final Flight flight;
  const FlightCard({super.key, required this.flight});

  Color _statusColor() {
    switch (flight.status.toLowerCase()) {
      case 'delayed':
        return Colors.red;
      case 'on-time':
        return Colors.green;
      case 'boarding':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _statusColor(),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                flight.status,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${flight.flightNumber} • ${flight.airline}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(flight.from),
                const Icon(Icons.flight),
                Text(flight.to),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Terminal ${flight.terminal}'),
                Text('Gate ${flight.gate}'),
                Text(flight.time),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
