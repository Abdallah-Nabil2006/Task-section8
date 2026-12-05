/// A city the user can pick — Part 2 of the assignment.
///
/// Each city carries its Open-Meteo coordinates, so the repo can fetch
/// its live weather with the same `getWeather(lat, lon)` call.
class City {
  const City({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  final String name;
  final double latitude; // °N
  final double longitude; // °E

  // The five cities from the assignment. Cairo is the default.
  static const City cairo =
      City(name: 'Cairo', latitude: 30.04, longitude: 31.24);
  static const City amman =
      City(name: 'Amman', latitude: 31.95, longitude: 35.93);
  static const City riyadh =
      City(name: 'Riyadh', latitude: 24.71, longitude: 46.68);
  static const City dubai =
      City(name: 'Dubai', latitude: 25.20, longitude: 55.27);
  static const City london =
      City(name: 'London', latitude: 51.51, longitude: -0.13);

  static const List<City> all = <City>[cairo, amman, riyadh, dubai, london];
}
