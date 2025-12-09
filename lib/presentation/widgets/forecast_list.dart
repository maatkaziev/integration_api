import 'package:flutter/material.dart';
import '../../domain/entities/ensemble_forecast.dart';

/// Widget to display hourly and daily forecast lists
class ForecastList extends StatelessWidget {
  final EnsembleForecast forecast;

  const ForecastList({super.key, required this.forecast});

  String _getWeatherDescription(int? code) {
    if (code == null) return 'Unknown';
    if (code == 0) return 'Clear';
    if (code <= 3) return 'Cloudy';
    if (code <= 49) return 'Fog';
    if (code <= 59) return 'Drizzle';
    if (code <= 69) return 'Rain';
    if (code <= 79) return 'Snow';
    if (code <= 84) return 'Showers';
    if (code <= 86) return 'Snow';
    if (code <= 99) return 'Storm';
    return 'Unknown';
  }

  String _formatTime(String timeString) {
    try {
      final dateTime = DateTime.parse(timeString);
      return '${dateTime.hour.toString().padLeft(2, '0')}:00';
    } catch (e) {
      return timeString;
    }
  }

  String _formatDate(String dateString) {
    try {
      final dateTime = DateTime.parse(dateString);
      final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return '${weekdays[dateTime.weekday - 1]} ${dateTime.day}/${dateTime.month}';
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Daily Forecast
        const Text(
          '7-Day Forecast',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: forecast.daily.time.length.clamp(0, 7),
            separatorBuilder: (context, index) => Divider(
              height: 1,
              color: Colors.grey.shade300,
            ),
            itemBuilder: (context, index) {
              final date = forecast.daily.time[index];
              final maxTemp = forecast.daily.temperature2mMax[index] ?? 0.0;
              final minTemp = forecast.daily.temperature2mMin[index] ?? 0.0;
              final precip = forecast.daily.precipitationSum[index] ?? 0.0;
              final weatherCode = forecast.daily.weatherCode[index] ?? 0;

              return ListTile(
                leading: Icon(
                  Icons.calendar_today,
                  color: Colors.blue.shade700,
                ),
                title: Text(
                  _formatDate(date),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(_getWeatherDescription(weatherCode)),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${maxTemp.toStringAsFixed(0)}°',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      '${minTemp.toStringAsFixed(0)}°',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                    if (precip > 0)
                      Text(
                        '${precip.toStringAsFixed(1)}mm',
                        style: TextStyle(
                          color: Colors.blue.shade700,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 24),
                // Hourly Forecast (next 24 hours)
        const Text(
          '24-Hour Forecast',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 150,
          child: Card(
            elevation: 2,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemCount: forecast.hourly.time.length.clamp(0, 24),
              itemBuilder: (context, index) {
                final time = forecast.hourly.time[index];
                final temp = forecast.hourly.temperature2m[index] ?? 0.0;
                final precip = forecast.hourly.precipitation[index] ?? 0.0;

                return Container(
                  width: 100,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _formatTime(time),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Icon(
                        Icons.wb_sunny,
                        size: 32,
                        color: Colors.amber.shade600,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${temp.toStringAsFixed(0)}°',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (precip > 0) ...[
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.water_drop,
                              size: 12,
                              color: Colors.blue.shade700,
                            ),
                            Text(
                              precip.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.blue.shade700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}