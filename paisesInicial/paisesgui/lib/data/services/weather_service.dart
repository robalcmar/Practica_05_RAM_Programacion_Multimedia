import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:paisesgui/config/config.dart';

class WeatherService {
  Future<Map<String, dynamic>> getWeather(
    double latitud,
    double longitud,
  ) async {
    final uri = Uri.parse(
      '$urlBaseWeather?latitude=$latitud&longitude=$longitud&current_weather=true',
    );
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('No se ha podido obtener la información meteorológica');
    }
    final datos = jsonDecode(response.body) as Map<String, dynamic>;
    return datos['current_weather'] as Map<String, dynamic>;
  }
}
