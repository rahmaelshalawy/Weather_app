import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/city.dart';
import '../models/weather.dart';
import '../providers/city_provider.dart';
import '../providers/weather_provider.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final city = ref.watch(selectedCityProvider);
    final weather = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(weatherProvider),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (final c in cities)
                  ElevatedButton(
                    onPressed: () =>
                        ref.read(selectedCityProvider.notifier).selectCity(c),
                    child: Text(c.name),
                  ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              city.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: weather.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Could not load weather.\nCheck your internet connection.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.red, fontSize: 16),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => ref.invalidate(weatherProvider),
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
                data: (w) => _WeatherView(weather: w),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherView extends StatelessWidget {
  final Weather weather;

  const _WeatherView({required this.weather});

  IconData get _icon {
    if (weather.temperature >= 30) return Icons.whatshot;
    if (weather.temperature >= 15) return Icons.wb_sunny;
    return Icons.ac_unit;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, size: 64),
          const SizedBox(height: 12),
          Text(
            '${weather.temperature.toStringAsFixed(1)} °C',
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Wind: ${weather.windSpeed.toStringAsFixed(1)} km/h',
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
