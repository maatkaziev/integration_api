import 'package:integration_api/data/datasources/weather_remote_datasource.dart';
import '../../domain/entities/ensemble_forecast.dart';
import '../../domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  WeatherRepositoryImpl({required this.remoteDataSource});
  @override
  Future<EnsembleForecast> getEnsembleForecast({
    required double latitude,
    required double longitude,
    required List<String> models,
  }) async {
    try {
      final dto = await remoteDataSource.getEnsembleForecast(
        latitude: latitude, 
        longitude: longitude, 
        models: models);
        return dto.toDomain();
    } catch (e) {
      throw Exception('Failed to get forecast: $e');
    }
  }
}