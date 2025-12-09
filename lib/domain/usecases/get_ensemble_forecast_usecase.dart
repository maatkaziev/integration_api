

import '../entities/ensemble_forecast.dart';
import '../repositories/weather_repository.dart';

class GetEnsembleForecastUsecase {
  final WeatherRepository repository;
  GetEnsembleForecastUsecase(this.repository);
  Future<EnsembleForecast> call({
    required double latitude,
    required double longitude,
    List<String> models = const ['gfs_seamless', 'ecmwf_ifs'],
  }) {
    return repository.getEnsembleForecast(
    latitude: latitude, 
    longitude: longitude,
    models: models
    );
  }
}