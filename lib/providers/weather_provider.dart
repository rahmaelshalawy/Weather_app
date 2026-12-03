import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/weather.dart';
import '../repo/weather_repo.dart';
import 'city_provider.dart';
import 'dio_provider.dart';

final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  return WeatherRepo(ref.watch(dioProvider));
});

// Watches the selected city, so Riverpod reloads automatically when it changes.
final weatherProvider = FutureProvider<Weather>((ref) {
  final city = ref.watch(selectedCityProvider);
  final repo = ref.watch(weatherRepoProvider);
  return repo.getWeather(city.latitude, city.longitude);
});
