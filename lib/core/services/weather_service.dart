import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../providers/weather_provider.dart';

class WeatherService {
  static const String _baseUrl = ApiConfig.openWeatherBaseUrl;
  static const String _apiKey = ApiConfig.openWeatherApiKey;

  // For demo purposes, we'll use mock data if API key is not set
  static bool get _hasApiKey => _apiKey != 'your_openweather_api_key_here';

  static Future<WeatherData?> getCurrentWeather(double lat, double lon) async {
    if (!_hasApiKey) {
      // Return mock data for demo
      return _getMockWeatherData();
    }

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/weather?lat=$lat&lon=$lon&appid=$_apiKey&units=metric'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return WeatherData(
          temperature: data['main']['temp'].toDouble(),
          humidity: data['main']['humidity'].toDouble(),
          windSpeed: data['wind']['speed'].toDouble(),
          condition: data['weather'][0]['main'],
          icon: data['weather'][0]['icon'],
          timestamp: DateTime.now(),
        );
      }
    } catch (e) {
      print('Error fetching weather: $e');
    }

    return _getMockWeatherData();
  }

  static Future<List<WeatherForecast>> getWeatherForecast(double lat, double lon) async {
    if (!_hasApiKey) {
      // Return mock forecast data
      return _getMockForecastData();
    }

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/forecast?lat=$lat&lon=$lon&appid=$_apiKey&units=metric'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final forecasts = <WeatherForecast>[];
        
        for (var item in data['list']) {
          if (item['dt_txt'].contains('12:00:00')) { // Daily forecasts at noon
            forecasts.add(WeatherForecast(
              date: DateTime.parse(item['dt_txt']),
              maxTemp: item['main']['temp_max'].toDouble(),
              minTemp: item['main']['temp_min'].toDouble(),
              condition: item['weather'][0]['main'],
              icon: item['weather'][0]['icon'],
              precipitation: (item['rain']?['3h'] ?? 0).toDouble(),
            ));
          }
        }

        return forecasts.take(5).toList();
      }
    } catch (e) {
      print('Error fetching forecast: $e');
    }

    return _getMockForecastData();
  }

  static WeatherData _getMockWeatherData() {
    return WeatherData(
      temperature: 22.5 + (DateTime.now().hour - 12) * 0.5,
      humidity: 65.0,
      windSpeed: 12.3,
      condition: 'Partly Cloudy',
      icon: 'partly_cloudy',
      timestamp: DateTime.now(),
    );
  }

  static List<WeatherForecast> _getMockForecastData() {
    final now = DateTime.now();
    return [
      WeatherForecast(
        date: now.add(const Duration(days: 1)),
        maxTemp: 25.0,
        minTemp: 18.0,
        condition: 'Sunny',
        icon: 'sunny',
        precipitation: 0.0,
      ),
      WeatherForecast(
        date: now.add(const Duration(days: 2)),
        maxTemp: 23.0,
        minTemp: 16.0,
        condition: 'Cloudy',
        icon: 'cloudy',
        precipitation: 15.0,
      ),
      WeatherForecast(
        date: now.add(const Duration(days: 3)),
        maxTemp: 20.0,
        minTemp: 14.0,
        condition: 'Rainy',
        icon: 'rainy',
        precipitation: 45.0,
      ),
      WeatherForecast(
        date: now.add(const Duration(days: 4)),
        maxTemp: 24.0,
        minTemp: 17.0,
        condition: 'Partly Cloudy',
        icon: 'partly_cloudy',
        precipitation: 5.0,
      ),
      WeatherForecast(
        date: now.add(const Duration(days: 5)),
        maxTemp: 26.0,
        minTemp: 19.0,
        condition: 'Sunny',
        icon: 'sunny',
        precipitation: 0.0,
      ),
    ];
  }

  // Get temperature data for charts (mock data for demo)
  static List<Map<String, dynamic>> getTemperatureHistory() {
    final now = DateTime.now();
    return List.generate(7, (index) {
      final date = now.subtract(Duration(days: 6 - index));
      return {
        'date': date,
        'temperature': 20.0 + (index * 0.8) + (date.hour - 12) * 0.3,
        'humidity': 60.0 + (index * 2),
        'windSpeed': 10.0 + (index * 0.5),
      };
    });
  }
}
