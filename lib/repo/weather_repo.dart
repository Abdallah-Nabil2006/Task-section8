import 'package:dio/dio.dart';

import '../models/weather.dart';

/// Talks to the Open-Meteo API (free, no key needed).
/// Part 1, step 5 of the assignment.
class WeatherRepo {
  const WeatherRepo(this._dio);

  final Dio _dio;

  static const String _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<Weather> getWeather(double latitude, double longitude) async {
    await Future.delayed(const Duration(seconds: 1));
    final Response<Map<String, dynamic>> response = await _dio.get(
      _baseUrl,
      queryParameters: <String, dynamic>{
        'latitude': latitude,
        'longitude': longitude,
        'current': 'temperature_2m,wind_speed_10m',
      },
    );
    return Weather.fromJson(response.data!);
  }
}
