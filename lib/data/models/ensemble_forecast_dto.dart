import '../../domain/entities/ensemble_forecast.dart';

class EnsembleForecastDto {
  final double latitude;
  final double longitude;
  final String timezone;
  final HourlyDto hourly;
  final DailyDto daily;

  EnsembleForecastDto({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.hourly,
    required this.daily,
  });
  factory EnsembleForecastDto.fromJson(Map<String, dynamic> json) {
    return EnsembleForecastDto(
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      timezone: json['timezone'] as String? ?? 'auto',
      hourly: HourlyDto.fromJson(json['hourly'] as Map<String, dynamic>? ?? {}),
      daily: DailyDto.fromJson(json['daily'] as Map<String, dynamic>? ?? {}),
    );
  }
  EnsembleForecast toDomain() {
    return EnsembleForecast(
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
      hourly: hourly.toDomain(),
      daily: daily.toDomain(),
    );
  }
}

class HourlyDto {
  final List<String> time;
  final List<double?> temperature2m;
  final List<double?> precipitation;
  final List<int?> weatherCode;
  final List<double?> windSpeed10m;

  HourlyDto({
    required this.time,
    required this.temperature2m,
    required this.precipitation,
    required this.weatherCode,
    required this.windSpeed10m,
  });
  factory HourlyDto.fromJson(Map<String, dynamic>
  json) {
    List<T?> safeList<T>(dynamic data, T?
    Function(dynamic) converter) {
      if (data == null) return [];
      if (data is! List) return [];
      return data.map((e) => e == null ? null :
      converter(e)).toList();
    }
    return HourlyDto(
      time: (json['time'] as List<dynamic>?)?.cast<String>() ?? [],
      temperature2m: safeList(
        json['temperature_2m'],
        (e) => (e as num).toDouble(),
      ),
      precipitation: safeList(
        json['precipitation'],
        (e) => (e as num).toDouble(),
      ),
      weatherCode: safeList(
        json['weather_code'],
        (e) => (e as num).toInt(),
      ),
      windSpeed10m: safeList(
        json['wind_speed_10m'],
        (e) => (e as num).toDouble(),
      ),
    );
  }
  HourlyForecast toDomain() {
    return HourlyForecast(
      time: time,
      temperature2m: temperature2m,
      precipitation: precipitation,
      weatherCode: weatherCode,
      windSpeed10m: windSpeed10m,
    );
  }
}
class DailyDto {
  final List<String> time;
  final List<double?> temperature2mMax;
  final List<double?> temperature2mMin;
  final List<double?> precipitationSum;
  final List<int?> weatherCode;

  DailyDto({
    required this.time,
    required this.temperature2mMax,
    required this.temperature2mMin,
    required this.precipitationSum,
    required this.weatherCode,
  });
  factory DailyDto.fromJson(Map<String, dynamic> json) {
    List<T?> safeList<T>(dynamic data, T? Function(dynamic) converter) {
      if (data == null) return [];
      if (data is! List) return [];
      return data.map((e) => e == null ? null : converter(e)).toList();
    }

    return DailyDto(
      time: (json['time'] as List<dynamic>?)?.cast<String>() ?? [],
      temperature2mMax: safeList(
        json['temperature_2m_max'],
        (e) => (e as num).toDouble(),
      ),
      temperature2mMin: safeList(
        json['temperature_2m_min'],
        (e) => (e as num).toDouble(),
      ),
      precipitationSum: safeList(
        json['precipitation_sum'],
        (e) => (e as num).toDouble(),
      ),
      weatherCode: safeList(
        json['weather_code'],
        (e) => (e as num).toInt(),
      ),
    );
  }
  DailyForecast toDomain() {
    return DailyForecast(
      time: time,
      temperature2mMax: temperature2mMax,
      temperature2mMin: temperature2mMin,
      precipitationSum: precipitationSum,
      weatherCode: weatherCode,
    );
  }
}

