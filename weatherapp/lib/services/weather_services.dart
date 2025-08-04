import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weatherapp/Model/weather_model.dart';
import 'package:weatherapp/Model/forecast_model.dart';

class WeatherService {
  static const String _apiKey = '662fb98e76c1558c847bb5ae0a5b1c24';

  /// Fetches current weather for the given city
  static Future<Weather?> fetchCurrentWeather(String city) async {
    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$_apiKey&units=metric';

    print('Fetching current weather for city: $city');
    print('Request URL: $url');

    final response = await http.get(Uri.parse(url));

    print('Response status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // Sometimes API sends cod as string, so check both
      if (data['cod'] != 200 && data['cod'] != '200') {
        print('API returned error: ${data['message']}');
        return null;
      }

      return Weather.fromJson(data);
    } else {
      print('Failed to fetch weather: ${response.reasonPhrase}');
      return null;
    }
  }

  /// Fetches 5-day forecast (1 entry per day at 12:00 PM) for the given city
  static Future<List<Forecast>> fetchFiveDayForecast(String city) async {
    final url =
        'https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$_apiKey&units=metric';

    final response = await http.get(Uri.parse(url));
    print('Forecast API call URL: $url');
    print('Forecast response status: ${response.statusCode}');
    print('Forecast response body: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // Check for API error inside JSON response
      if (data['cod'] != '200') {
        print('Forecast API error: ${data['message']}');
        return [];
      }

      final List list = data['list'];

      // Filter forecast to one entry per day (at 12:00:00)
      final forecastList = list
          .where((item) => item['dt_txt'].contains('12:00:00'))
          .map<Forecast>((item) => Forecast.fromJson(item))
          .toList();

      return forecastList;
    } else {
      print("5-day forecast fetch failed: ${response.body}");
      return [];
    }
  }
}
