import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const String _apiKey = 'your api'; // Replace with your API key
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  // Fetch weather data by city name
  Future<Weather> getWeather(String cityName) async {
    try {
      // Build the API URL
      final url = Uri.parse(
        '$_baseUrl/weather?q=$cityName&appid=$_apiKey&units=metric',
      );

      // Make the HTTP request
      final response = await http.get(url);

      // Check if request was successful
      if (response.statusCode == 200) {
        // Parse JSON and create Weather object
        final data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the city name.');
      } else {
        throw Exception('Failed to load weather data. Try again later.');
      }
    } catch (e) {
      // Handle network errors
      if (e.toString().contains('SocketException')) {
        throw Exception('No internet connection. Please check your network.');
      }
      rethrow;
    }
  }

  // Get weather icon URL
  String getIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }
}