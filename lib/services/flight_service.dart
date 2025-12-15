import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/flight_model.dart';

class FlightService {
  static const String url = 'https://media1.trypx.app/test/flights/city/BOM';

  Future<List<Flight>> fetchFlights() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      print("API RAW RESPONSE >>>");
      print(response.body);
      print("END OF RESPONSE");

      final List data = json.decode(response.body);
      return data.map((e) => Flight.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load flights');
    }
  }
}
