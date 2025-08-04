class Forecast {
  final String date;
  final double temperature;
  final String icon;
  final String description;

  Forecast({
    required this.date,
    required this.temperature,
    required this.icon,
    required this.description,
  });

  factory Forecast.fromJson(Map<String, dynamic> json) {
    return Forecast(
      date: json['dt_txt'],
      temperature: json['main']['temp'].toDouble(),
      icon: json['weather'][0]['icon'],
      description: json['weather'][0]['description'],
    );
  }
}
