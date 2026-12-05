/// Weather model — Part 1, step 3 of the assignment.
///
/// The Open-Meteo response looks like:
/// {
///   "current": {
///     "time": "2026-12-03T05:45",
///     "temperature_2m": 13.1,
///     "wind_speed_10m": 4.3
///   }
/// }
/// So the values live inside json["current"].
class Weather {
  const Weather({
    required this.temperature,
    required this.windSpeed,
  });

  final double temperature; // °C
  final double windSpeed; // km/h

  factory Weather.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> current =
        json['current'] as Map<String, dynamic>;
    return Weather(
      temperature: (current['temperature_2m'] as num).toDouble(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
    );
  }
}
