
import 'package:dio/dio.dart';

import '../models/ensemble_forecast_dto.dart';

class WeatherRemoteDataSource {
  final Dio _dio;
  static const String _baseUrl = 'https://api.open-meteo.com/v1';

  WeatherRemoteDataSource({Dio? dio}) : _dio = dio ?? Dio();

  Future<EnsembleForecastDto> getEnsembleForecast({
    required double latitude,
    required double longitude,
    required List<String> models, 
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/forecast',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'hourly': 'temperature_2m,precipitation,weather_code,wind_speed_10m',
          'daily': 'temperature_2m_max,temperature_2m_min,precipitation_sum,weather_code',
          'timezone': 'auto',
        },
      );

      if (response.statusCode == 200) {
        if (response.data is Map && response.data.containsKey('error')) {
          throw Exception('API Error: ${response.data['error']}');
        }

        return EnsembleForecastDto.fromJson(response.data);
      } else {
        throw Exception('Failed to load weather: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception('API Error: ${e.response?.data['reason'] ?? e.message}');
      }
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}