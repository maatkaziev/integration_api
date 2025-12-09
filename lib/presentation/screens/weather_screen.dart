import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/weather_providers.dart';
import '../widgets/weather_card.dart';
import '../widgets/forecast_list.dart';

class WeatherScreen extends ConsumerStatefulWidget {
  const WeatherScreen({super.key});

  @override
  ConsumerState<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends ConsumerState<WeatherScreen> {
  final _latitudeController = TextEditingController(text: '52.52');
  final _longitudeController = TextEditingController(text: '13.41');

  @override
  void dispose() {
    _latitudeController.dispose();
    _longitudeController.dispose();
    super.dispose();
  }

  void _fetchWeather() {
    final latitude = double.tryParse(_latitudeController.text.trim());
    final longitude = double.tryParse(_longitudeController.text.trim());
    if (latitude == null || longitude == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid numbers for coordinates'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (latitude < -90 || latitude > 90) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Latitude must be between -90 and 90'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Validate longitude range: -180 to 180
    if (longitude < -180 || longitude > 180) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Longitude must be between -180 and 180'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    ref
        .read(weatherStateProvider.notifier)
        .fetchForecast(latitude: latitude, longitude: longitude);
  }

  @override
  Widget build(BuildContext context) {
    final weatherState = ref.watch(weatherStateProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Open-Meteo Ensemble API'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Enter Coordinates',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _latitudeController,
                      decoration: const InputDecoration(
                        labelText: 'Latitude',
                        hintText: 'e.g., 52.52 (range: -90 to 90)',
                        border: OutlineInputBorder(),
                        helperText: 'Must be between -90 and 90',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _longitudeController,
                      decoration: const InputDecoration(
                        labelText: 'Longitude',
                        hintText: 'e.g., 13.41 (range: -180 to 180)',
                        border: OutlineInputBorder(),
                        helperText: 'Must be between -180 and 180',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ExpansionTile(
                      title: const Text(
                        '📍 Example Coordinates',
                        style: TextStyle(fontSize: 14),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildExampleCoordinate(
                                'Berlin, Germany',
                                '52.52',
                                '13.41',
                              ),
                              _buildExampleCoordinate(
                                'New York, USA',
                                '40.71',
                                '-74.01',
                              ),
                              _buildExampleCoordinate(
                                'Tokyo, Japan',
                                '35.68',
                                '139.69',
                              ),
                              _buildExampleCoordinate(
                                'London, UK',
                                '51.51',
                                '-0.13',
                              ),
                              _buildExampleCoordinate(
                                'Sydney, Australia',
                                '-33.87',
                                '151.21',
                              ),
                              _buildExampleCoordinate(
                                'Moscow, Russia',
                                '55.75',
                                '37.62',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: weatherState.isLoading ? null : _fetchWeather,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: weatherState.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : const Text('Fetch Weather Forecast'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (weatherState.error != null)
              Card(
                color: Colors.red.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.red.shade700),
                          const SizedBox(width: 8),
                          Text(
                            'Error',
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        weatherState.error!,
                        style: TextStyle(color: Colors.red.shade700),
                      ),
                    ],
                  ),
                ),
              ),
            if (weatherState.forecast != null) ...[
              const SizedBox(height: 16),
              WeatherCard(forecast: weatherState.forecast!),
              const SizedBox(height: 16),
              ForecastList(forecast: weatherState.forecast!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildExampleCoordinate(String city, String lat, String lon) {
    return InkWell(
      onTap: () {
        setState(() {
          _latitudeController.text = lat;
          _longitudeController.text = lon;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            Icon(Icons.location_on, size: 16, color: Colors.blue.shade700),
            const SizedBox(width: 8),
            Expanded(child: Text(city, style: const TextStyle(fontSize: 13))),
            Text(
              '$lat, $lon',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
                fontFamily: 'monospace',
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios,
              size: 12,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
