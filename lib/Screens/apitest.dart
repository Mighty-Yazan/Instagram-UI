import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiTest extends StatefulWidget {
  const ApiTest({super.key});

  @override
  State<ApiTest> createState() => _ApiTestState();
}

class _ApiTestState extends State<ApiTest> {
  List<dynamic> forecasts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  Future<void> fetchWeather() async {
    final url = Uri.parse('http://192.168.1.133:5126/WeatherForecast');    // 10.0.2.2 for Android emulator
    final res = await http.get(url);

    if (res.statusCode == 200) {
      setState(() {
        forecasts = jsonDecode(res.body);
        loading = false;
      });
    } else {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API Test')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: forecasts.length,
        itemBuilder: (context, i) {
          final f = forecasts[i];
          return ListTile(
            title: Text('Date: ${f['date']}'),
            subtitle: Text(
                'Temp: ${f['temperatureC']}°C | Summary: ${f['summary']}'),
          );
        },
      ),
    );
  }
}
