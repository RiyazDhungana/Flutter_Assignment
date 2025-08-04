import 'package:get/get.dart';
import 'package:weatherapp/Model/weather_model.dart';
import 'package:weatherapp/Model/forecast_model.dart';

import 'package:weatherapp/services/weather_services.dart';

class WeatherController extends GetxController {
  var isLoading = false.obs;
  var weather = Rxn<Weather>();
  var forecastList = <Forecast>[].obs;
  var errorMessage = ''.obs;

  Future<void> fetchWeather(String city) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      if (city.isEmpty) {
        errorMessage.value = 'Please enter a city name';
        weather.value = null;
        forecastList.clear();
        return;
      }

      final current = await WeatherService.fetchCurrentWeather(city);

      if (current == null) {
        errorMessage.value = 'City not found or API error.';
        weather.value = null;
        forecastList.clear();
        return;
      }

      final forecast = await WeatherService.fetchFiveDayForecast(city);

      weather.value = current;
      forecastList.value = forecast;
    } catch (e) {
      errorMessage.value = 'Could not fetch weather data. Try again.';
      weather.value = null;
      forecastList.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
