import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../models/weather.dart';
import '../providers/providers.dart';

/// Part 1, step 8: a ConsumerWidget that watches weatherProvider
/// and shows loading / data / error with .when(...).
/// Part 2: a city dropdown on top — picking a city updates
/// selectedCityProvider and weatherProvider reloads on its own.
/// All state and asynchronous loading are handled through Riverpod.
class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<Weather> weather = ref.watch(weatherProvider);
    final City city = ref.watch(selectedCityProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Live Weather'),
        actions: <Widget>[
          // BONUS: Refresh button — ref.invalidate reloads the provider.
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: () => ref.invalidate(weatherProvider),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          // Part 2: city picker. Changing it updates selectedCityProvider,
          // and weatherProvider reloads automatically.
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: DropdownButton<City>(
              value: city,
              items: City.all
                  .map((City city) => DropdownMenuItem<City>(
                        value: city,
                        child: Text(city.name),
                      ))
                  .toList(),
              onChanged: (City? newCity) {
                if (newCity != null) {
                  ref.read(selectedCityProvider.notifier).select(newCity);
                }
              },
            ),
          ),
          Expanded(
            child: weather.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (Object error, StackTrace stackTrace) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const Icon(Icons.cloud_off, size: 64, color: Colors.red),
                      const SizedBox(height: 16),
                      const Text(
                        'Could not load the weather.\nCheck your internet connection.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.red, fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                      // BONUS: "Try again" button for the error state.
                      ElevatedButton(
                        onPressed: () => ref.invalidate(weatherProvider),
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
              ),
              data: (Weather weather) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    // BONUS: icon that depends on the temperature.
                    Icon(
                      _temperatureIcon(weather.temperature),
                      size: 80,
                      color: Colors.orange,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      city.name,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${weather.temperature}°C',
                      style: const TextStyle(
                          fontSize: 48, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Wind: ${weather.windSpeed} km/h',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _temperatureIcon(double temperature) {
    if (temperature >= 30) return Icons.wb_sunny; // hot
    if (temperature >= 20) return Icons.wb_cloudy; // mild
    return Icons.ac_unit; // cold
  }
}
