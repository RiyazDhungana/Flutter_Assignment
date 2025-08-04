class Weather {
  final String cityName;
  final double temperature;
  final String description;
  final int humidity;
  final String iconCode;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.iconCode,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'],
      humidity: json['main']['humidity'],
      iconCode: json['weather'][0]['icon'],
    );
  }

  // Helper to get full icon URL
  String get iconUrl => 'https://openweathermap.org/img/wn/$iconCode@2x.png';
}
