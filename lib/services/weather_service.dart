import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  Future<Map<String, dynamic>> fetchWeather(double lat, double lon) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '$lat',
      'longitude': '$lon',
      'current': 'temperature_2m,apparent_temperature,weather_code',
      'hourly': 'temperature_2m,precipitation_probability,weather_code',
      'daily': 'temperature_2m_max,temperature_2m_min,weather_code',
      'timezone': 'auto',
    });

    final res = await http.get(uri);
    if (res.statusCode != 200) throw Exception('Failed to load weather');
    return jsonDecode(res.body);
  }

  Future<Map<String, dynamic>?> geocodeCity(String name) async {
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': name,
      'count': '1',
      'language': 'en',
      'format': 'json',
    });

    final res = await http.get(uri);
    if (res.statusCode != 200) return null;
    final data = jsonDecode(res.body);
    final results = data['results'];
    if (results == null || results.isEmpty) return null;
    return results[0];
  }
}
