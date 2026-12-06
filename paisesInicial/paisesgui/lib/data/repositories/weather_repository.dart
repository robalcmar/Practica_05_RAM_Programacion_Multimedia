import 'package:paisesgui/data/services/weather_service.dart';

class WeatherRepository {
  final WeatherService _service = WeatherService();

  Future<Map<String, dynamic>> getWeather(double latitud, double longitud) {
    return _service.getWeather(latitud, longitud);
  }
}
