# Weather App

Real weather data from the Open-Meteo API, built with Flutter, Riverpod and Dio.

## Features
- Shows current temperature and wind speed for a selected city.
- Cities: Cairo, Amman, Riyadh, Dubai, London. Weather reloads automatically when the city changes.
- Loading, data and error states. The error state has a "Try again" button.
- Refresh button and a temperature-based icon.

## Architecture
- `models/`: data classes (`Weather`, `City`)
- `repo/`: API calls with Dio (`WeatherRepo`)
- `providers/`: Riverpod providers (`dioProvider`, `selectedCityProvider`, `weatherProvider`)
- `screens/`: UI (`WeatherScreen`)

No `setState` or `FutureBuilder` is used. All state is managed with Riverpod.

## API
https://api.open-meteo.com/v1/forecast (no API key required)

## Run
```
flutter create --project-name weather_app .
flutter pub get
flutter run
```
