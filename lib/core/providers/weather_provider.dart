import 'package:flutter/foundation.dart';
import '../services/weather_service.dart';

class WeatherData {
  final double temperature;
  final double humidity;
  final double windSpeed;
  final String condition;
  final String icon;
  final DateTime timestamp;

  WeatherData({
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
    required this.icon,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'condition': condition,
      'icon': icon,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      temperature: json['temperature'],
      humidity: json['humidity'],
      windSpeed: json['windSpeed'],
      condition: json['condition'],
      icon: json['icon'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}

class WeatherForecast {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final String condition;
  final String icon;
  final double precipitation;

  WeatherForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.condition,
    required this.icon,
    required this.precipitation,
  });
}

class WeatherProvider extends ChangeNotifier {
  WeatherData? _currentWeather;
  List<WeatherForecast> _forecast = [];
  bool _isLoading = false;
  String? _error;

  WeatherData? get currentWeather => _currentWeather;
  List<WeatherForecast> get forecast => _forecast;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchWeatherData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // For demo purposes, using mock coordinates (you can get real coordinates from GPS)
      const double lat = 50.4501; // Kyiv coordinates
      const double lon = 30.5234;

      // Load current weather
      _currentWeather = await WeatherService.getCurrentWeather(lat, lon);
      
      // Load forecast
      _forecast = await WeatherService.getWeatherForecast(lat, lon);

      _error = null;
    } catch (e) {
      // Fallback to mock data if API fails
      _currentWeather = WeatherData(
        temperature: 22.5,
        humidity: 65.0,
        windSpeed: 12.3,
        condition: 'Partly Cloudy',
        icon: 'partly_cloudy',
        timestamp: DateTime.now(),
      );

      _forecast = [
        WeatherForecast(
          date: DateTime.now().add(const Duration(days: 1)),
          maxTemp: 25.0,
          minTemp: 18.0,
          condition: 'Sunny',
          icon: 'sunny',
          precipitation: 0.0,
        ),
        WeatherForecast(
          date: DateTime.now().add(const Duration(days: 2)),
          maxTemp: 23.0,
          minTemp: 16.0,
          condition: 'Cloudy',
          icon: 'cloudy',
          precipitation: 15.0,
        ),
        WeatherForecast(
          date: DateTime.now().add(const Duration(days: 3)),
          maxTemp: 20.0,
          minTemp: 14.0,
          condition: 'Rainy',
          icon: 'rainy',
          precipitation: 45.0,
        ),
        WeatherForecast(
          date: DateTime.now().add(const Duration(days: 4)),
          maxTemp: 24.0,
          minTemp: 17.0,
          condition: 'Partly Cloudy',
          icon: 'partly_cloudy',
          precipitation: 5.0,
        ),
        WeatherForecast(
          date: DateTime.now().add(const Duration(days: 5)),
          maxTemp: 26.0,
          minTemp: 19.0,
          condition: 'Sunny',
          icon: 'sunny',
          precipitation: 0.0,
        ),
      ];

      _error = 'Failed to fetch weather data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void refreshWeather() {
    fetchWeatherData();
  }
}
