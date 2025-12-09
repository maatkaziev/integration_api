import '../entities/ensemble_forecast.dart';

abstract class WeatherRepository {
 Future<EnsembleForecast> getEnsembleForecast({
 required double latitude,
 required double longitude,
 required List<String> models,
 });
}