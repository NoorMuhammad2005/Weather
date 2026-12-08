class WeatherModel {
  final String city;
  final String country;
  final double temperature;
  final String condition;
  final double feelsLike;
  final int humidity;
  final double wind;
  final String sunrise;
  final String sunset;

  WeatherModel({
    required this.city,
    required this.country,
    required this.temperature,
    required this.condition,
    required this.feelsLike,
    required this.humidity,
    required this.wind,
    required this.sunrise,
    required this.sunset,
  });
}