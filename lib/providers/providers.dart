import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../models/weather.dart';
import '../repo/weather_repo.dart';

/// Part 1, step 4: one shared Dio instance.
final Provider<Dio> dioProvider = Provider<Dio>((Ref ref) => Dio());

/// Part 1, step 6: the repo, built from the shared Dio.
final Provider<WeatherRepo> weatherRepoProvider =
    Provider<WeatherRepo>((Ref ref) => WeatherRepo(ref.watch(dioProvider)));

/// Part 2: the selected city, held in a Notifier so the UI can change it.
/// Default is Cairo. The screen calls
/// `ref.read(selectedCityProvider.notifier).select(city)`.
class CityNotifier extends Notifier<City> {
  @override
  City build() => City.cairo;

  void select(City city) => state = city;
}

final NotifierProvider<CityNotifier, City> selectedCityProvider =
    NotifierProvider<CityNotifier, City>(CityNotifier.new);

/// Part 1, step 7, updated for Part 2: loads the weather of the
/// *selected* city. Because it watches selectedCityProvider, Riverpod
/// reloads it automatically when the city changes — no manual API call.
final FutureProvider<Weather> weatherProvider =
    FutureProvider<Weather>((Ref ref) async {
  final City city = ref.watch(selectedCityProvider);
  final WeatherRepo repo = ref.watch(weatherRepoProvider);
  return repo.getWeather(city.latitude, city.longitude);
});
