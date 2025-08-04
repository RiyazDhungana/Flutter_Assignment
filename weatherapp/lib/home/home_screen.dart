import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weatherapp/Weathercontroller/weather_controller.dart';
import '../Login/Controller/Login_Controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final loginController = Get.find<LoginController>();
  final weatherController = Get.put(WeatherController());

  final TextEditingController cityController = TextEditingController(
    text: 'Kathmandu',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF5936B4), Color(0xFF362A84)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Top bar with logout
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Weather App',
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.logout,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                loginController.logout();
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),

                        // City input + Search button
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: cityController,
                                style: const TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: 'Enter city',
                                  hintStyle: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.2),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () {
                                final city = cityController.text.trim();
                                if (city.isNotEmpty) {
                                  weatherController.fetchWeather(city);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white.withOpacity(0.3),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text('Search'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),

                        // Weather display or loading/error messages
                        Obx(() {
                          if (weatherController.isLoading.value) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            );
                          }

                          if (weatherController.errorMessage.value.isNotEmpty) {
                            return Text(
                              weatherController.errorMessage.value,
                              style: const TextStyle(
                                color: Colors.redAccent,
                                fontSize: 16,
                              ),
                              textAlign: TextAlign.center,
                            );
                          }

                          final weather = weatherController.weather.value;

                          if (weather == null) {
                            return const Text(
                              'Search for a city to get weather',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                              textAlign: TextAlign.center,
                            );
                          }

                          return Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  weather.cityName,
                                  style: const TextStyle(
                                    fontSize: 32,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Image.network(weather.iconUrl),
                                const SizedBox(height: 10),
                                Text(
                                  '${weather.temperature.toStringAsFixed(1)} °C',
                                  style: const TextStyle(
                                    fontSize: 48,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  StringExtension(
                                        weather.description,
                                      ).capitalizeFirst ??
                                      weather.description,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Humidity: ${weather.humidity}%',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(height: 30),

                                // 5-day forecast list horizontally scrollable
                                SizedBox(
                                  height: 130,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    clipBehavior: Clip.hardEdge,
                                    itemCount:
                                        weatherController.forecastList.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(width: 12),
                                    itemBuilder: (context, index) {
                                      final forecast =
                                          weatherController.forecastList[index];
                                      return Container(
                                        width: 110,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        margin: EdgeInsets.zero,
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.15),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              forecast.date.split(' ')[0],
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Image.network(
                                              'https://openweathermap.org/img/wn/${forecast.icon}@2x.png',
                                              width: 50,
                                              height: 50,
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              StringExtension(
                                                    forecast.description,
                                                  ).capitalizeFirst ??
                                                  forecast.description,
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                color: Colors.white70,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

extension StringExtension on String {
  String? get capitalizeFirst =>
      isEmpty ? null : '${this[0].toUpperCase()}${substring(1)}';
}
