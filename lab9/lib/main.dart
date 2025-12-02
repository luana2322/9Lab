import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const ClimaApp());
}

class ClimaApp extends StatelessWidget {
  const ClimaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clima Weather App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoadingScreen(),
    );
  }
}

// --- Screen 1: Loading Screen ---
class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  String apiKey = 'YOUR_OPENWEATHERMAP_API_KEY'; // Thay bằng API key của bạn

  @override
  void initState() {
    super.initState();
    getLocationAndWeather();
  }

  Future<void> getLocationAndWeather() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low);
      double lat = position.latitude;
      double lon = position.longitude;

      String url =
          'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&units=metric&appid=$apiKey';

      var response = await http.get(Uri.parse(url));
      var data = jsonDecode(response.body);

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => WeatherScreen(weatherData: data),
        ),
      );
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Could not get location')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

// --- Screen 2: Weather Screen ---
class WeatherScreen extends StatefulWidget {
  final dynamic weatherData;

  const WeatherScreen({super.key, required this.weatherData});

  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String cityName = '';
  dynamic weatherData;
  String apiKey = 'YOUR_OPENWEATHERMAP_API_KEY';

  final TextEditingController cityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    weatherData = widget.weatherData;
    cityName = weatherData['name'];
  }

  Future<void> getWeatherByCity(String city) async {
    try {
      String url =
          'https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey';

      var response = await http.get(Uri.parse(url));
      var data = jsonDecode(response.body);

      setState(() {
        weatherData = data;
        cityName = data['name'];
      });
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not get weather for this city')));
    }
  }

  @override
  Widget build(BuildContext context) {
    double temp = weatherData['main']['temp'];
    String description = weatherData['weather'][0]['description'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima Weather App'),
        backgroundColor: Colors.blue[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              '$cityName',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '${temp.toStringAsFixed(1)}°C',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '$description',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Enter City Name',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    if (cityController.text.isNotEmpty) {
                      getWeatherByCity(cityController.text);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
