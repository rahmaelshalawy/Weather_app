import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  test('Weather.fromJson parses current values', () {
    final weather = Weather.fromJson({
      'current': {'temperature_2m': 22.4, 'wind_speed_10m': 11},
    });
    expect(weather.temperature, 22.4);
    expect(weather.windSpeed, 11.0);
  });
}
