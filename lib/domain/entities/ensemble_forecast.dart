class EnsembleForecast {
  final double latitude;
  final double longitude;
  final String timezone;
  final HourlyForecast hourly;
  final DailyForecast daily;

  const EnsembleForecast({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.hourly,
    required this.daily,
  });
}

class HourlyForecast {
  final List<String> time;
  final List<double?> temperature2m;
  final List<double?> precipitation;
  final List<int?> weatherCode;
  final List<double?> windSpeed10m;

  const HourlyForecast({
    required this.time,
    required this.temperature2m,
    required this.precipitation,
    required this.weatherCode,
    required this.windSpeed10m,
  });
}

class DailyForecast {
  final List<String> time;
  final List<double?> temperature2mMax;
  final List<double?> temperature2mMin;
  final List<double?> precipitationSum;
  final List<int?> weatherCode;

  const DailyForecast({
    required this.time,
    required this.temperature2mMax,
    required this.temperature2mMin,
    required this.precipitationSum,
    required this.weatherCode,
  });
}