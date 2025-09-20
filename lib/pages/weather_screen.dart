// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  bool loading = false;
  String city = '';
  Map<String, dynamic>? weatherData;

  Future<void> _loadWeather(String cityName) async {
    setState(() => loading = true);
    final geo = await _geocodeCity(cityName);
    if (geo == null) {
      setState(() => loading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('City not found')),
        );
      }
      return;
    }

    final lat = geo['latitude'];
    final lon = geo['longitude'];
    final data = await _fetchWeather(lat, lon);
    setState(() {
      weatherData = data;
      city = "${geo['name']}, ${geo['country']}";
      loading = false;
    });
  }

  Future<Map<String, dynamic>?> _geocodeCity(String name) async {
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': name,
      'count': '5',
      'language': 'en',
      'format': 'json',
    });
    final res = await http.get(uri);
    if (res.statusCode != 200) return null;
    final data = jsonDecode(res.body);
    final results = data['results'];
    if (results == null || results.isEmpty) return null;

    if (results.length == 1) {
      return results[0];
    } else {
      final chosen = await showDialog<Map<String, dynamic>>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Select location"),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: results.length,
              itemBuilder: (context, i) {
                final place = results[i];
                final label =
                    "${place['name']}, ${place['admin1'] ?? ''}, ${place['country']}";
                return ListTile(
                  title: Text(label),
                  onTap: () => Navigator.pop(ctx, place),
                );
              },
            ),
          ),
        ),
      );
      return chosen;
    }
  }

  Future<Map<String, dynamic>> _fetchWeather(double lat, double lon) async {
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

  String _labelForCode(int code) {
    if (code == 0) return 'Clear';
    if ([1, 2].contains(code)) return 'Partly Cloudy';
    if (code == 3) return 'Cloudy';
    if ([45, 48].contains(code)) return 'Fog';
    if ([51, 53, 55, 61, 63, 65].contains(code)) return 'Rain';
    if ([80, 81, 82].contains(code)) return 'Showers';
    if ([95, 96, 99].contains(code)) return 'Thunderstorms';
    return 'Unknown';
  }

  IconData _iconFor(String label) {
    if (label.contains('Thunder')) return Icons.flash_on;
    if (label.contains('Rain') || label.contains('Showers')) return Icons.umbrella;
    if (label.contains('Cloud')) return Icons.cloud;
    if (label.contains('Clear')) return Icons.wb_sunny;
    return Icons.wb_cloudy;
  }

  @override
  Widget build(BuildContext context) {
    final current = weatherData?['current'];
    final hourly = weatherData?['hourly'];
    final daily = weatherData?['daily'];

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/weather_back.png', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.3)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _searchCtrl,
                    decoration: InputDecoration(
                      hintText: 'Search city',
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          final query = _searchCtrl.text.trim();
                          if (query.isNotEmpty) _loadWeather(query);
                        },
                      ),
                    ),
                    onSubmitted: (value) {
                      if (value.trim().isNotEmpty) _loadWeather(value.trim());
                    },
                  ),
                  const SizedBox(height: 16),
                  loading
                      ? const CircularProgressIndicator()
                      : current == null
                          ? const Expanded(
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    
                                    SizedBox(height: 16),
                                    Text(
                                      'Search for a city to check the weather 🌍',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 12),
                                    Text(
                                      '💡 Tip: Dry clothes in the sun instead of using a dryer ☀️',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 16,
                                        fontStyle: FontStyle.italic,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  city,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(color: Colors.white),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      _iconFor(_labelForCode(current['weather_code'])),
                                      color: Colors.white,
                                      size: 32,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${current['temperature_2m']}°C • ${_labelForCode(current['weather_code'])}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(color: Colors.white),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Feels like ${current['apparent_temperature']}°C',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: Colors.white70),
                                ),
                              ],
                            ),
                  const SizedBox(height: 24),
                  if (hourly != null)
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 24,
                        itemBuilder: (context, i) {
                          final time = DateTime.parse(hourly['time'][i]);
                          final temp = hourly['temperature_2m'][i];
                          final pop = hourly['precipitation_probability'][i];
                          final code = hourly['weather_code'][i];
                          final label = _labelForCode(code);
                          return Container(
                            width: 80,
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.85),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('${time.hour}:00',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)),
                                Icon(_iconFor(label)),
                                Text('${temp.round()}°'),
                                if (pop > 0)
                                  Text('${pop.round()}%',
                                      style: const TextStyle(color: Colors.blue)),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  const SizedBox(height: 16),
                  if (daily != null)
                    Expanded(
                      child: ListView.builder(
                        itemCount: daily['time'].length,
                        itemBuilder: (context, i) {
                          final date = DateTime.parse(daily['time'][i]);
                          final min = daily['temperature_2m_min'][i];
                          final max = daily['temperature_2m_max'][i];
                          final code = daily['weather_code'][i];
                          final label = _labelForCode(code);
                          return Card(
                            color: Colors.white.withOpacity(0.85),
                            child: ListTile(
                              leading: Text(
                                DateFormat('E').format(date),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              title: Row(
                                children: [
                                  Icon(_iconFor(label)),
                                  const SizedBox(width: 8),
                                  Text(label),
                                ],
                              ),
                              trailing: Text('${max.round()}° / ${min.round()}°'),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
