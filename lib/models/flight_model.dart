class Flight {
  final String flightNumber;
  final String airline;
  final String status;
  final String nature;
  final String from;
  final String to;
  final String terminal;
  final String gate;
  final String time;

  Flight({
    required this.flightNumber,
    required this.airline,
    required this.status,
    required this.nature,
    required this.from,
    required this.to,
    required this.terminal,
    required this.gate,
    required this.time,
  });

  factory Flight.fromJson(Map<String, dynamic> json) {
    return Flight(
      flightNumber: json['flight_no'] ?? json['flightNumber'] ?? '',
      airline: json['airline_name'] ?? json['airline'] ?? '',
      status: json['status'] ?? '',
      nature: json['nature'] ?? '',
      from: json['from_city'] ?? json['from'] ?? '',
      to: json['to_city'] ?? json['to'] ?? '',
      terminal: json['terminal'] ?? '',
      gate: json['gate'] ?? '',
      time: json['scheduled_time'] ?? json['time'] ?? '',
    );
  }
}
