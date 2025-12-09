import 'package:flutter/material.dart';
import '../../domain/entities/ensemble_forecast.dart';

class WeatherCard extends StatelessWidget {
  final EnsembleForecast forecast;

  const WeatherCard({super.key, required this.forecast});

  String _getWeatherDescription(int? code) {
    if (code == null) return 'Unknown';
    if (code == 0) return 'Clear sky';
    if (code <= 3) return 'Partly cloudy';
    if (code <= 49) return 'Fog';
    if (code <= 59) return 'Drizzle';
    if (code <= 69) return 'Rain';
    if (code <= 79) return 'Snow';
    if (code <= 84) return 'Rain showers';
    if (code <= 86) return 'Snow showers';
    if (code <= 99) return 'Thunderstorm';
    return 'Unknown';
  }

  @override
  Widget build(BuildContext context) {
    final hourly = forecast.hourly;
    final daily = forecast.daily;

    if (hourly.time.isEmpty || daily.time.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('No weather data available'),
        ),
      );
    }

    final currentTemp = hourly.temperature2m.first ?? 0.0;
    final currentWeatherCode = hourly.weatherCode.first ?? 0;
    final todayMax = daily.temperature2mMax.first ?? 0.0;
    final todayMin = daily.temperature2mMin.first ?? 0.0;
    final todayPrecip = daily.precipitationSum.first ?? 0.0;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${currentTemp.toStringAsFixed(1)}°C',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getWeatherDescription(currentWeatherCode),
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
                Icon(
                  Icons.wb_sunny,
                  size: 64,
                  color: Colors.amber.shade600,
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildInfoItem(
                  icon: Icons.arrow_upward,
                  label: 'High',
                  value: '${todayMax.toStringAsFixed(1)}°C',
                ),
                _buildInfoItem(
                  icon: Icons.arrow_downward,
                  label: 'Low',
                  value: '${todayMin.toStringAsFixed(1)}°C',
                ),
                _buildInfoItem(
                  icon: Icons.water_drop,
                  label: 'Precip',
                  value: '${todayPrecip.toStringAsFixed(1)} mm',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Divider(color: Colors.grey.shade300),
            const SizedBox(height: 8),
            Text(
              'Location: ${forecast.latitude.toStringAsFixed(2)}, ${forecast.longitude.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
            Text(
              'Timezone: ${forecast.timezone}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
    Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.blue.shade700),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}