import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/datasources/weather_remote_datasource.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../domain/repositories/weather_repository.dart';
import '../../domain/usecases/get_ensemble_forecast_usecase.dart';
import '../../domain/entities/ensemble_forecast.dart';

final weatherDataSourceProvider = Provider<WeatherRemoteDataSource>((ref) {
  return WeatherRemoteDataSource();
});

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  final dataSource = ref.watch(weatherDataSourceProvider);
  return WeatherRepositoryImpl(remoteDataSource: dataSource);
});

final getForecastUseCaseProvider = Provider<GetEnsembleForecastUsecase>((ref) {
  final repository = ref.watch(weatherRepositoryProvider);
  return GetEnsembleForecastUsecase(repository);
});

class WeatherState {
  final EnsembleForecast? forecast;
  final bool isLoading;
  final String? error;

  WeatherState({
    this.forecast,
    this.isLoading = false,
    this.error,
  });

  WeatherState copyWith({
    EnsembleForecast? forecast,
    bool? isLoading,
    String? error,
  }) {
    return WeatherState(
      forecast: forecast ?? this.forecast,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
class WeatherNotifier extends StateNotifier<WeatherState> {
  final GetEnsembleForecastUsecase useCase;

  WeatherNotifier(this.useCase) : super(WeatherState());
  Future<void> fetchForecast({
    required double latitude,
    required double longitude,
    List<String> models = const ['gfs_seamless'],
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {

      final forecast = await useCase(
        latitude: latitude,
        longitude: longitude,
        models: models,
      );

      state = state.copyWith(
        forecast: forecast,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}

final weatherStateProvider =
    StateNotifierProvider<WeatherNotifier, WeatherState>((ref) {
  final useCase = ref.watch(getForecastUseCaseProvider);
  return WeatherNotifier(useCase);
});